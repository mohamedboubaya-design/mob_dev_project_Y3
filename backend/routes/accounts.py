import secrets

from fastapi import APIRouter, Depends, HTTPException

from keys import badge_for, caller, matches, scramble
from pool import wire
from shapes import SignIn, SignUp

gate = APIRouter(prefix="/auth", tags=["auth"])

PUBLIC = "id, name, phone, email, role, notify_requests, notify_promos, created_at"


def with_addresses(link, person: dict) -> dict:
    person["addresses"] = link.execute(
        "select label, line, commune from user_addresses where user_id = %s order by id",
        (person["id"],),
    ).fetchall()
    return person


@gate.post("/register", status_code=201)
def register(form: SignUp):
    fresh_id = "u_" + secrets.token_hex(5)
    with wire() as link:
        taken = link.execute("select 1 from users where phone = %s", (form.phone,)).fetchone()
        if taken:
            raise HTTPException(409, "Ce numéro est déjà utilisé.")
        person = link.execute(
            f"""insert into users (id, name, phone, email, password_hash, role)
                values (%s, %s, %s, %s, %s, %s) returning {PUBLIC}""",
            (fresh_id, form.name, form.phone, form.email, scramble(form.password), form.role),
        ).fetchone()
        person["addresses"] = []
    return {"token": badge_for(fresh_id), "user": person}


@gate.post("/login")
def login(form: SignIn):
    with wire() as link:
        found = link.execute(
            f"select {PUBLIC}, password_hash from users where phone = %s", (form.phone,)
        ).fetchone()
        if not found or not matches(form.password, found.pop("password_hash")):
            raise HTTPException(401, "Numéro ou mot de passe incorrect.")
        with_addresses(link, found)
    return {"token": badge_for(found["id"]), "user": found}


@gate.get("/me")
def me(who: dict = Depends(caller)):
    with wire() as link:
        found = link.execute(f"select {PUBLIC} from users where id = %s", (who["id"],)).fetchone()
        return with_addresses(link, found)
