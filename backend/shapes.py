from datetime import datetime, timezone
from typing import Literal

from pydantic import BaseModel, Field, field_validator

PHONE = r"^0[5-7][0-9]{8}$"


class SignUp(BaseModel):
    name: str = Field(min_length=3, max_length=60)
    phone: str = Field(pattern=PHONE)
    email: str | None = Field(default=None, pattern=r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
    password: str = Field(min_length=6, max_length=72)
    role: Literal["client", "prestataire"] | None = None

    @field_validator("name")
    @classmethod
    def trimmed(cls, v: str) -> str:
        v = " ".join(v.split())
        if len(v) < 3:
            raise ValueError("Le nom doit contenir au moins 3 caractères.")
        return v


class SignIn(BaseModel):
    phone: str = Field(pattern=PHONE)
    password: str = Field(min_length=1)


class Booking(BaseModel):
    provider_id: str = Field(min_length=1)
    service: str = Field(min_length=2, max_length=80)
    description: str = Field(min_length=10, max_length=1000)
    address: str = Field(min_length=5, max_length=200)
    latitude: float | None = Field(default=None, ge=-90, le=90)
    longitude: float | None = Field(default=None, ge=-180, le=180)
    scheduled_at: datetime
    photo: str | None = Field(default=None, pattern=r"^https://")

    @field_validator("scheduled_at")
    @classmethod
    def not_in_past(cls, when: datetime) -> datetime:
        if when.tzinfo is None:
            when = when.replace(tzinfo=timezone.utc)
        if when < datetime.now(timezone.utc):
            raise ValueError("La date d'intervention doit être dans le futur.")
        return when


class Move(BaseModel):
    status: Literal["acceptee", "terminee", "annulee"]


class Verdict(BaseModel):
    request_id: str = Field(min_length=1)
    stars: int = Field(ge=1, le=5)
    comment: str = Field(default="", max_length=1000)


class Pin(BaseModel):
    provider_id: str = Field(min_length=1)
