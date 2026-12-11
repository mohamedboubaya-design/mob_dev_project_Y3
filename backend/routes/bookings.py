import secrets

from fastapi import APIRouter, Depends, HTTPException

from keys import caller
from pool import wire
from shapes import Booking, Move

desk = APIRouter(prefix="/requests", tags=["requests"])

FULL = """
select q.id, q.client_id, c.name as client_name, c.phone as client_phone,
       q.provider_id, p.name as provider_name, q.service, q.description, q.address,
       q.latitude, q.longitude, q.scheduled_at, q.created_at, q.photo, q.status,
       q.cancelled_by, exists (select 1 from reviews v where v.request_id = q.id) as reviewed
from requests q
join users c on c.id = q.client_id
join users p on p.id = q.provider_id
"""

NEXT = {"enAttente": {"acceptee", "annulee"}, "acceptee": {"terminee", "annulee"}}


def fetch(link, rid: str):
    return link.execute(FULL + " where q.id = %s", (rid,)).fetchone()


@desk.post("", status_code=201)
def book(form: Booking, who: dict = Depends(caller)):
    if form.provider_id == who["id"]:
        raise HTTPException(422, "Vous ne pouvez pas vous réserver vous-même.")
    rid = "r_" + secrets.token_hex(5)
    with wire() as link:
        pro = link.execute("select available from providers where id = %s", (form.provider_id,)).fetchone()
        if pro is None:
            raise HTTPException(404, "Prestataire introuvable.")
        if not pro["available"]:
            raise HTTPException(409, "Ce prestataire n'est pas disponible pour le moment.")
        link.execute(
            """insert into requests (id, client_id, provider_id, service, description, address,
                                     latitude, longitude, scheduled_at, photo)
               values (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)""",
            (rid, who["id"], form.provider_id, form.service, form.description, form.address,
             form.latitude, form.longitude, form.scheduled_at, form.photo),
        )
        return fetch(link, rid)


@desk.get("")
def mine(who: dict = Depends(caller)):
    with wire() as link:
        return link.execute(
            FULL + " where q.client_id = %s or q.provider_id = %s order by q.scheduled_at desc",
            (who["id"], who["id"]),
        ).fetchall()


@desk.get("/{rid}")
def one(rid: str, who: dict = Depends(caller)):
    with wire() as link:
        job = fetch(link, rid)
    if job is None or who["id"] not in (job["client_id"], job["provider_id"]):
        raise HTTPException(404, "Demande introuvable.")
    return job


@desk.patch("/{rid}/status")
def move(rid: str, form: Move, who: dict = Depends(caller)):
    with wire() as link:
        job = link.execute(
            "select client_id, provider_id, status from requests where id = %s for update", (rid,)
        ).fetchone()
        if job is None or who["id"] not in (job["client_id"], job["provider_id"]):
            raise HTTPException(404, "Demande introuvable.")
        side = "prestataire" if who["id"] == job["provider_id"] else "client"
        if form.status not in NEXT.get(job["status"], set()):
            raise HTTPException(409, f"Impossible de passer de « {job['status']} » à « {form.status} ».")
        if form.status in ("acceptee", "terminee") and side != "prestataire":
            raise HTTPException(403, "Seul le prestataire peut faire cette action.")
        link.execute(
            "update requests set status = %s, cancelled_by = %s where id = %s",
            (form.status, side if form.status == "annulee" else None, rid),
        )
        return fetch(link, rid)
