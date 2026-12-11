-- Fixy: cloud database schema (Supabase PostgreSQL), in 3NF.
--
-- Column names follow the app's SQLite tables (lib/features/*/data/repositories/*_db.dart)
-- so local and remote rows map one to one. IDs stay TEXT, like in SQLite.
--
-- Where this differs from SQLite, it is to reach 3NF:
--   * wilaya depends on commune, so communes get their own table (no commune -> wilaya
--     transitive dependency inside providers).
--   * services_json, coverage_json and addresses_json are lists, so they become the child
--     tables provider_services, provider_coverage and user_addresses (1NF).
--   * a provider's name and phone live in users (providers.id = users.id), not twice.
--   * requests keep only client_id; client_name / client_phone come from users by JOIN.
--   * reviews keep only request_id; provider and author come from the request by JOIN.
--   * rating and "from price" are never stored: they are computed in providers_view.
--
-- Run once in Supabase > SQL Editor. Re-running drops and recreates everything.

drop view if exists providers_view;
drop table if exists favorites, reviews, requests, provider_coverage, provider_services,
  providers, user_addresses, users, communes, categories cascade;
drop function if exists check_verified_review, check_request_transition cascade;

-- ---------------------------------------------------------------- reference data

create table categories (
  id     text primary key,          -- the Dart enum name: plombier, electricien, ...
  label  text not null,             -- "Plombier"
  domain text not null              -- "Plomberie"
);

create table communes (
  name   text primary key,          -- "Bab Ezzouar"
  wilaya text not null              -- "Alger"
);
create index communes_wilaya_idx on communes (wilaya);

-- ---------------------------------------------------------------- accounts

create table users (
  id              text primary key,
  name            text not null check (length(trim(name)) >= 3),
  phone           text not null unique check (phone ~ '^0[5-7][0-9]{8}$'),
  email           text unique check (email is null or email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  password_hash   text not null,    -- bcrypt, never the plain password
  role            text check (role in ('client', 'prestataire')),
  notify_requests boolean not null default true,
  notify_promos   boolean not null default false,
  created_at      timestamptz not null default now()
);

create table user_addresses (
  id      bigint generated always as identity primary key,
  user_id text not null references users (id) on delete cascade,
  label   text not null,            -- "Domicile", "Parents"
  line    text not null,
  commune text not null references communes (name)
);

-- ---------------------------------------------------------------- providers

create table providers (
  id                text primary key references users (id) on delete cascade,
  category          text not null references categories (id),
  commune           text not null references communes (name),
  bio               text not null default '',
  years_experience  integer not null default 0 check (years_experience between 0 and 70),
  photo             text check (photo is null or photo like 'https://%'),  -- Cloudinary URL only
  verified          boolean not null default false,
  available         boolean not null default true,
  available_weekend boolean not null default false,
  urgent            boolean not null default false
);
create index providers_category_idx on providers (category);
create index providers_commune_idx on providers (commune);

create table provider_services (
  id          bigint generated always as identity primary key,
  provider_id text not null references providers (id) on delete cascade,
  name        text not null check (length(trim(name)) > 0),
  price_da    integer not null check (price_da > 0),
  unique (provider_id, name)
);

create table provider_coverage (
  provider_id text not null references providers (id) on delete cascade,
  commune     text not null references communes (name),
  primary key (provider_id, commune)
);

-- ---------------------------------------------------------------- requests

create table requests (
  id           text primary key,
  client_id    text not null references users (id),
  provider_id  text not null references providers (id),
  service      text not null,
  description  text not null,
  address      text not null,
  latitude     double precision check (latitude is null or latitude between -90 and 90),
  longitude    double precision check (longitude is null or longitude between -180 and 180),
  scheduled_at timestamptz not null,
  created_at   timestamptz not null default now(),
  photo        text check (photo is null or photo like 'https://%'),  -- Cloudinary URL only
  status       text not null default 'enAttente'
               check (status in ('enAttente', 'acceptee', 'terminee', 'annulee')),
  cancelled_by text check (cancelled_by in ('client', 'prestataire')),
  check ((status = 'annulee') = (cancelled_by is not null)),
  check (client_id <> provider_id)
);
create index requests_client_idx on requests (client_id);
create index requests_provider_idx on requests (provider_id);

-- Status machine, enforced in the database too (the API checks it first):
--   enAttente -> acceptee | annulee
--   acceptee  -> terminee | annulee
--   terminee, annulee -> final
create function check_request_transition() returns trigger language plpgsql as $$
begin
  if new.status is distinct from old.status and not (
       (old.status = 'enAttente' and new.status in ('acceptee', 'annulee'))
    or (old.status = 'acceptee'  and new.status in ('terminee', 'annulee'))
  ) then
    raise exception 'invalid status transition: % -> %', old.status, new.status
      using errcode = 'check_violation';
  end if;
  return new;
end $$;

create trigger requests_transition
  before update of status on requests
  for each row execute function check_request_transition();

-- ---------------------------------------------------------------- reviews

-- A review is "verified": it belongs to exactly one request (unique), and that request
-- must be finished. Provider and author are read from the request, so a review can only
-- ever be written by the client who booked that provider.
create table reviews (
  id         text primary key,
  request_id text not null unique references requests (id) on delete cascade,
  stars      integer not null check (stars between 1 and 5),
  comment    text not null default '' check (length(comment) <= 1000),
  created_at timestamptz not null default now()
);

create function check_verified_review() returns trigger language plpgsql as $$
begin
  if not exists (select 1 from requests r where r.id = new.request_id and r.status = 'terminee') then
    raise exception 'review refused: request % is not completed', new.request_id
      using errcode = 'check_violation';
  end if;
  return new;
end $$;

create trigger reviews_verified
  before insert or update of request_id on reviews
  for each row execute function check_verified_review();

-- ---------------------------------------------------------------- favorites

create table favorites (
  user_id     text not null references users (id) on delete cascade,
  provider_id text not null references providers (id) on delete cascade,
  created_at  timestamptz not null default now(),
  primary key (user_id, provider_id)
);

-- ---------------------------------------------------------------- computed view

-- What the app shows on a provider card: profile + name/phone + wilaya + rating + from price.
create view providers_view with (security_invoker = true) as
select p.id, u.name, u.phone, p.category, c.wilaya, p.commune, p.bio, p.years_experience,
       p.photo, p.verified, p.available, p.available_weekend, p.urgent,
       coalesce(rv.rating, 0)::float8   as rating,
       coalesce(rv.review_count, 0)::int as review_count,
       coalesce(sv.from_price, 0)::int  as from_price
from providers p
join users u    on u.id = p.id
join communes c on c.name = p.commune
left join (
  select r.provider_id, round(avg(v.stars)::numeric, 2) as rating, count(*) as review_count
  from reviews v join requests r on r.id = v.request_id
  group by r.provider_id
) rv on rv.provider_id = p.id
left join (
  select provider_id, min(price_da) as from_price from provider_services group by provider_id
) sv on sv.provider_id = p.id;

-- The app reaches the data only through the FastAPI server, which connects as the
-- database owner. Turn on RLS with no policies so Supabase's public Data API
-- (anon key) cannot read or write these tables directly.
alter table categories        enable row level security;
alter table communes          enable row level security;
alter table users             enable row level security;
alter table user_addresses    enable row level security;
alter table providers         enable row level security;
alter table provider_services enable row level security;
alter table provider_coverage enable row level security;
alter table requests          enable row level security;
alter table reviews           enable row level security;
alter table favorites         enable row level security;
