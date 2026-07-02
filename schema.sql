-- AR Staging schema — run once in the Supabase SQL editor.
-- Tables are prefixed ar_ to keep them separate from the ERP tables.

create table if not exists ar_properties (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz default now()
);

create table if not exists ar_rooms (
  id uuid primary key default gen_random_uuid(),
  property_id uuid references ar_properties(id) on delete cascade,
  name text not null,
  marker_id int not null unique check (marker_id between 0 and 63),
  marker_size float8 not null default 0.15,
  created_at timestamptz default now()
);

create table if not exists ar_placements (
  id uuid primary key default gen_random_uuid(),
  room_id uuid references ar_rooms(id) on delete cascade,
  model_id text not null,
  x float8 not null,
  z float8 not null,
  rotation_y float8 not null default 0,
  scale float8 not null default 1,
  updated_at timestamptz default now()
);

-- Internal-tool trust level: anon key can read/write (same as the ERP).
alter table ar_properties enable row level security;
alter table ar_rooms enable row level security;
alter table ar_placements enable row level security;

create policy "anon all" on ar_properties for all using (true) with check (true);
create policy "anon all" on ar_rooms for all using (true) with check (true);
create policy "anon all" on ar_placements for all using (true) with check (true);
