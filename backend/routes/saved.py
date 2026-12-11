from fastapi import APIRouter, Depends, HTTPException, Response

from keys import caller
from pool import wire
from shapes import Pin

hearts = APIRouter(prefix="/favorites", tags=["favorites"])


@hearts.get("")
def listing(who: dict = Depends(caller)):
    with wire() as link:
        return link.execute(
            """select f.user_id, f.provider_id, f.created_at, to_jsonb(p) as provider
               from favorites f join providers_view p on p.id = f.provider_id
               where f.user_id = %s order by f.created_at desc""",
            (who["id"],),
        ).fetchall()


@hearts.post("", status_code=201)
def add(form: Pin, who: dict = Depends(caller)):
    with wire() as link:
        if not link.execute("select 1 from providers where id = %s", (form.provider_id,)).fetchone():
            raise HTTPException(404, "Prestataire introuvable.")
        link.execute(
            "insert into favorites (user_id, provider_id) values (%s, %s) on conflict do nothing",
            (who["id"], form.provider_id),
        )
    return {"user_id": who["id"], "provider_id": form.provider_id}


@hearts.delete("/{pid}", status_code=204)
def drop(pid: str, who: dict = Depends(caller)):
    with wire() as link:
        link.execute("delete from favorites where user_id = %s and provider_id = %s", (who["id"], pid))
    return Response(status_code=204)
