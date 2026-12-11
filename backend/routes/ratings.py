import secrets

from fastapi import APIRouter, Depends, HTTPException

from keys import caller
from pool import wire
from shapes import Verdict

wall = APIRouter(prefix="/reviews", tags=["reviews"])

FULL = """
select v.id, q.provider_id, v.request_id, q.client_id as author_id, u.name as author_name,
       v.stars, v.comment, v.created_at
from reviews v
join requests q on q.id = v.request_id
join users u on u.id = q.client_id
"""


@wall.get("")
def for_provider(provider_id: str):
    with wire() as link:
        return link.execute(
            FULL + " where q.provider_id = %s order by v.created_at desc", (provider_id,)
        ).fetchall()


@wall.post("", status_code=201)
def leave(form: Verdict, who: dict = Depends(caller)):
    with wire() as link:
        job = link.execute(
            "select client_id, status from requests where id = %s", (form.request_id,)
        ).fetchone()
        if job is None or job["client_id"] != who["id"]:
            raise HTTPException(404, "Demande introuvable.")
        if job["status"] != "terminee":
            raise HTTPException(409, "Vous pourrez noter le prestataire une fois l'intervention terminée.")
        if link.execute("select 1 from reviews where request_id = %s", (form.request_id,)).fetchone():
            raise HTTPException(409, "Vous avez déjà noté cette intervention.")
        vid = "v_" + secrets.token_hex(5)
        link.execute(
            "insert into reviews (id, request_id, stars, comment) values (%s, %s, %s, %s)",
            (vid, form.request_id, form.stars, form.comment.strip()),
        )
        return link.execute(FULL + " where v.id = %s", (vid,)).fetchone()
