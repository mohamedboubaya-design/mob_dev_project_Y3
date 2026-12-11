from contextlib import asynccontextmanager

from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse
from psycopg import errors

from pool import tank
from routes.accounts import gate
from routes.bookings import desk
from routes.pros import shelf
from routes.ratings import wall
from routes.saved import hearts


@asynccontextmanager
async def lifespan(_: FastAPI):
    tank.open()
    yield
    tank.close()


app = FastAPI(title="Fixy API", version="0.1.0", lifespan=lifespan)

app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"])

for piece in (gate, shelf, desk, wall, hearts):
    app.include_router(piece)


@app.get("/health")
def health():
    return {"ok": True}


@app.exception_handler(RequestValidationError)
async def bad_input(_: Request, exc: RequestValidationError):
    problems = [
        {"field": ".".join(str(p) for p in slip["loc"][1:]), "message": slip["msg"]}
        for slip in exc.errors()
    ]
    return JSONResponse(status_code=422, content={"detail": "Données invalides.", "errors": problems})


@app.exception_handler(errors.UniqueViolation)
async def duplicate(_: Request, exc: errors.UniqueViolation):
    return JSONResponse(status_code=409, content={"detail": "Cet élément existe déjà."})


@app.exception_handler(errors.ForeignKeyViolation)
async def dangling(_: Request, exc: errors.ForeignKeyViolation):
    return JSONResponse(status_code=422, content={"detail": "Référence inconnue."})


@app.exception_handler(errors.CheckViolation)
async def refused(_: Request, exc: errors.CheckViolation):
    return JSONResponse(status_code=409, content={"detail": exc.diag.message_primary or "Règle non respectée."})
