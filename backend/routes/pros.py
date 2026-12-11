from fastapi import APIRouter, HTTPException, Query

from pool import wire

shelf = APIRouter(tags=["providers"])

EXTRAS = """
coalesce((select json_agg(json_build_object('name', s.name, 'priceDa', s.price_da) order by s.price_da)
          from provider_services s where s.provider_id = v.id), '[]') as services,
coalesce((select json_agg(z.commune order by z.commune)
          from provider_coverage z where z.provider_id = v.id), '[]') as coverage
"""


@shelf.get("/categories")
def categories():
    with wire() as link:
        return link.execute("select id, label, domain from categories order by label").fetchall()


@shelf.get("/communes")
def communes(wilaya: str | None = None):
    with wire() as link:
        if wilaya:
            return link.execute(
                "select name, wilaya from communes where wilaya = %s order by name", (wilaya,)
            ).fetchall()
        return link.execute("select name, wilaya from communes order by wilaya, name").fetchall()


@shelf.get("/providers")
def providers(
    wilaya: str | None = None,
    category: str | None = None,
    min_rating: float | None = Query(default=None, ge=0, le=5),
    max_price: int | None = Query(default=None, gt=0),
):
    asks, bits = ["true"], []
    if wilaya:
        asks.append("wilaya = %s")
        bits.append(wilaya)
    if category:
        asks.append("category = %s")
        bits.append(category)
    if min_rating is not None:
        asks.append("rating >= %s")
        bits.append(min_rating)
    if max_price is not None:
        asks.append("from_price > 0 and from_price <= %s")
        bits.append(max_price)
    sql = (
        "select v.*, " + EXTRAS + " from providers_view v where "
        + " and ".join(asks)
        + " order by verified desc, rating desc, review_count desc"
    )
    with wire() as link:
        return link.execute(sql, bits).fetchall()


@shelf.get("/providers/{pid}")
def provider(pid: str):
    with wire() as link:
        pro = link.execute(
            "select v.*, " + EXTRAS + " from providers_view v where v.id = %s", (pid,)
        ).fetchone()
    if pro is None:
        raise HTTPException(404, "Prestataire introuvable.")
    return pro
