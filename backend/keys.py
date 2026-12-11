import os
from datetime import datetime, timedelta, timezone

import bcrypt
import jwt
from fastapi import Depends, HTTPException
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer

from pool import wire

ink = os.environ["FIXY_SECRET"]
door = HTTPBearer(auto_error=False)


def scramble(plain: str) -> str:
    return bcrypt.hashpw(plain.encode(), bcrypt.gensalt(10)).decode()


def matches(plain: str, stored: str) -> bool:
    return bcrypt.checkpw(plain.encode(), stored.encode())


def badge_for(uid: str) -> str:
    until = datetime.now(timezone.utc) + timedelta(days=7)
    return jwt.encode({"sub": uid, "exp": until}, ink, algorithm="HS256")


def caller(creds: HTTPAuthorizationCredentials | None = Depends(door)) -> dict:
    if creds is None:
        raise HTTPException(401, "Connexion requise.")
    try:
        uid = jwt.decode(creds.credentials, ink, algorithms=["HS256"])["sub"]
    except jwt.PyJWTError:
        raise HTTPException(401, "Session expirée, reconnectez-vous.")
    with wire() as link:
        me = link.execute("select id, name, phone, role from users where id = %s", (uid,)).fetchone()
    if me is None:
        raise HTTPException(401, "Compte introuvable.")
    return me
