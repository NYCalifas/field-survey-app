-- Field Survey: initial schema (pilot, single-company tenant).
-- Generated from lib/data/db.dart; keep the two in step.
-- Every table carries org_id. Row-level security isolates organisations and
-- applies the role rules: base data is read-only except for admins.
-- Users get org_id and role in auth app_metadata (set by an admin), e.g.
--   {"org_id": "00000000-0000-4000-8000-00000000a001", "role": "admin"}

create or replace function app_org() returns text language sql stable as $$
  select coalesce(auth.jwt() -> 'app_metadata' ->> 'org_id', '')
$$;
create or replace function app_role() returns text language sql stable as $$
  select coalesce(auth.jwt() -> 'app_metadata' ->> 'role', '')
$$;

-- Per-role permission switches the admin can change without a release.
create table role_permissions (
  org_id text not null,
  role text not null,
  permission text not null,
  primary key (org_id, role, permission)
);
create or replace function app_can(p text) returns boolean language sql stable as $$
  select exists (select 1 from role_permissions where org_id = app_org() and role = app_role() and permission = p)
$$;

-- Consultants see only the buildings assigned to them, until an end date.
create table user_assignments (
  org_id text not null,
  user_id uuid not null references auth.users(id) on delete cascade,
  building_id text not null,
  ends_on date,
  primary key (org_id, user_id, building_id)
);

create or replace function touch_updated_at() returns trigger language plpgsql as $$
begin new.updated_at := now(); return new; end $$;

create table sites (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  code text,
  name text
);
create index on sites (org_id, updated_at);
create trigger sites_touch before insert or update on sites for each row execute function touch_updated_at();
alter table sites enable row level security;
create policy sites_read on sites for select using (org_id = app_org());
create policy sites_admin_write on sites for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table buildings (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  site_id text,
  code text,
  name text,
  address text,
  building_type text
);
create index on buildings (org_id, updated_at);
create trigger buildings_touch before insert or update on buildings for each row execute function touch_updated_at();
alter table buildings enable row level security;
create policy buildings_read on buildings for select using (org_id = app_org());
create policy buildings_admin_write on buildings for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table floors (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  building_id text,
  code text,
  name text
);
create index on floors (org_id, updated_at);
create trigger floors_touch before insert or update on floors for each row execute function touch_updated_at();
alter table floors enable row level security;
create policy floors_read on floors for select using (org_id = app_org());
create policy floors_admin_write on floors for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table units (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  building_id text,
  name text,
  type_of_care text
);
create index on units (org_id, updated_at);
create trigger units_touch before insert or update on units for each row execute function touch_updated_at();
alter table units enable row level security;
create policy units_read on units for select using (org_id = app_org());
create policy units_admin_write on units for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table rooms (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  source_room_id bigint,
  floor_id text,
  unit_id text,
  number text,
  name text,
  room_type text,
  status text,
  area_nsf double precision,
  zone text,
  sub_building_id text,
  extra_json text
);
create index on rooms (org_id, updated_at);
create trigger rooms_touch before insert or update on rooms for each row execute function touch_updated_at();
alter table rooms enable row level security;
create policy rooms_read on rooms for select using (org_id = app_org());
create policy rooms_admin_write on rooms for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table import_batches (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  kind text,
  file_name text,
  imported_by text,
  imported_at timestamptz,
  added bigint,
  changed bigint,
  retired_count bigint,
  rejected bigint
);
create index on import_batches (org_id, updated_at);
create trigger import_batches_touch before insert or update on import_batches for each row execute function touch_updated_at();
alter table import_batches enable row level security;
create policy import_batches_read on import_batches for select using (org_id = app_org());
create policy import_batches_admin_write on import_batches for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table rating_scales (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  name text,
  values_json text
);
create index on rating_scales (org_id, updated_at);
create trigger rating_scales_touch before insert or update on rating_scales for each row execute function touch_updated_at();
alter table rating_scales enable row level security;
create policy rating_scales_read on rating_scales for select using (org_id = app_org());
create policy rating_scales_admin_write on rating_scales for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table templates (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  template_key text,
  version bigint,
  name text,
  discipline text,
  scale_id text,
  published boolean,
  optional_pack boolean
);
create index on templates (org_id, updated_at);
create trigger templates_touch before insert or update on templates for each row execute function touch_updated_at();
alter table templates enable row level security;
create policy templates_read on templates for select using (org_id = app_org());
create policy templates_admin_write on templates for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table template_categories (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  template_id text,
  name text,
  sort_order bigint
);
create index on template_categories (org_id, updated_at);
create trigger template_categories_touch before insert or update on template_categories for each row execute function touch_updated_at();
alter table template_categories enable row level security;
create policy template_categories_read on template_categories for select using (org_id = app_org());
create policy template_categories_admin_write on template_categories for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table template_items (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  category_id text,
  item_key text,
  name text,
  uniformat text,
  help_text text,
  note_required_at_or_below bigint,
  default_cost double precision,
  sort_order bigint
);
create index on template_items (org_id, updated_at);
create trigger template_items_touch before insert or update on template_items for each row execute function touch_updated_at();
alter table template_items enable row level security;
create policy template_items_read on template_items for select using (org_id = app_org());
create policy template_items_admin_write on template_items for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table parameter_assignments (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  level text,
  target_id text,
  template_key text,
  required_flag boolean,
  inherit boolean
);
create index on parameter_assignments (org_id, updated_at);
create trigger parameter_assignments_touch before insert or update on parameter_assignments for each row execute function touch_updated_at();
alter table parameter_assignments enable row level security;
create policy parameter_assignments_read on parameter_assignments for select using (org_id = app_org());
create policy parameter_assignments_admin_write on parameter_assignments for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table surveys (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  scope_level text,
  scope_id text,
  name text,
  surveyor_id text,
  status text,
  survey_date timestamptz
);
create index on surveys (org_id, updated_at);
create trigger surveys_touch before insert or update on surveys for each row execute function touch_updated_at();
alter table surveys enable row level security;
create policy surveys_read on surveys for select using (org_id = app_org());
create policy surveys_write on surveys for insert with check (org_id = app_org() and app_can('survey.edit'));
create policy surveys_update on surveys for update using (org_id = app_org() and app_can('survey.edit')) with check (org_id = app_org());

create table observations (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  survey_id text,
  location_level text,
  location_id text,
  template_id text,
  item_key text,
  rating bigint,
  quantity double precision,
  priority text,
  action text,
  cost double precision,
  note text
);
create index on observations (org_id, updated_at);
create trigger observations_touch before insert or update on observations for each row execute function touch_updated_at();
alter table observations enable row level security;
create policy observations_read on observations for select using (org_id = app_org());
create policy observations_write on observations for insert with check (org_id = app_org() and app_can('survey.edit'));
create policy observations_update on observations for update using (org_id = app_org() and app_can('survey.edit')) with check (org_id = app_org());

create table photos (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  observation_id text,
  local_path text,
  remote_path text,
  caption text,
  taken_at timestamptz,
  uploaded boolean
);
create index on photos (org_id, updated_at);
create trigger photos_touch before insert or update on photos for each row execute function touch_updated_at();
alter table photos enable row level security;
create policy photos_read on photos for select using (org_id = app_org());
create policy photos_write on photos for insert with check (org_id = app_org() and app_can('survey.edit'));
create policy photos_update on photos for update using (org_id = app_org() and app_can('survey.edit')) with check (org_id = app_org());

create table change_requests (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  room_id text,
  field text,
  current_value text,
  proposed_value text,
  requested_by text,
  status text
);
create index on change_requests (org_id, updated_at);
create trigger change_requests_touch before insert or update on change_requests for each row execute function touch_updated_at();
alter table change_requests enable row level security;
create policy change_requests_read on change_requests for select using (org_id = app_org());
create policy change_requests_write on change_requests for insert with check (org_id = app_org() and app_can('survey.edit'));
create policy change_requests_update on change_requests for update using (org_id = app_org() and app_can('survey.edit')) with check (org_id = app_org());

create table floor_plans (
  id text primary key,
  org_id text not null,
  updated_at timestamptz not null default now(),
  device_id text,
  retired boolean not null default false,
  name text,
  floor_ids_json text,
  version bigint,
  source text,
  plan_json text
);
create index on floor_plans (org_id, updated_at);
create trigger floor_plans_touch before insert or update on floor_plans for each row execute function touch_updated_at();
alter table floor_plans enable row level security;
create policy floor_plans_read on floor_plans for select using (org_id = app_org());
create policy floor_plans_admin_write on floor_plans for all using (org_id = app_org() and app_role() = 'admin') with check (org_id = app_org() and app_role() = 'admin');

create table audit_events (
  id text primary key,
  org_id text not null,
  user_id text,
  device_id text,
  entity text,
  entity_id text,
  action text,
  before_json text,
  after_json text,
  at timestamptz,
  synced boolean
);
create index on audit_events (org_id, at);
alter table audit_events enable row level security;
create policy audit_read on audit_events for select using (org_id = app_org() and app_role() in ('admin','facilities_manager'));
create policy audit_insert on audit_events for insert with check (org_id = app_org() and user_id = auth.uid()::text);
-- Append-only: no update or delete policy.

-- Approved and locked surveys reject changes, whatever the client sends.
create or replace function block_locked_observations() returns trigger language plpgsql as $$
begin
  if exists (select 1 from surveys s where s.id = new.survey_id and s.status in ('approved','locked')) then
    raise exception 'survey % is locked', new.survey_id;
  end if;
  return new;
end $$;
create trigger observations_locked before insert or update on observations
  for each row execute function block_locked_observations();

-- Consultant scope: narrow the read policies on rooms and surveys to assigned buildings.
create or replace function consultant_can_see_floor(fid text) returns boolean language sql stable as $$
  select app_role() <> 'consultant' or exists (
    select 1 from floors f join user_assignments a on a.building_id = f.building_id
    where f.id = fid and a.user_id = auth.uid() and (a.ends_on is null or a.ends_on >= current_date))
$$;
drop policy rooms_read on rooms;
create policy rooms_read on rooms for select using (org_id = app_org() and consultant_can_see_floor(floor_id));

-- Photos bucket (private). Paths: {org_id}/{survey_id}/{photo_id}.jpg
insert into storage.buckets (id, name, public) values ('photos', 'photos', false) on conflict do nothing;
create policy photos_rw on storage.objects for all
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = app_org())
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = app_org());

-- Default permission switches for the YNHH pilot org.
insert into role_permissions (org_id, role, permission)
select '00000000-0000-4000-8000-00000000a001', r, p from (values
  ('admin','import.base'),('admin','import.results'),('admin','templates.edit'),('admin','users.manage'),('admin','survey.edit'),('admin','survey.approve'),('admin','export'),
  ('facilities_manager','survey.edit'),('facilities_manager','survey.approve'),('facilities_manager','export'),
  ('space_planner','survey.edit'),('space_planner','export'),('space_planner','changeRequest.create'),
  ('consultant','survey.edit')
) v(r, p);
