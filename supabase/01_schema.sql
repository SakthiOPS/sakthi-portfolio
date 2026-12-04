-- SAKTHI PORTFOLIO: schema + RLS + storage + seed. Safe to re-run.
create or replace function public.set_updated_at() returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at = now(); return new; end $$;

create table if not exists public.admin_profile (
  user_id uuid primary key references auth.users(id) on delete cascade,
  singleton boolean not null default true unique check (singleton),
  username text not null check (username ~ '^[A-Za-z0-9_.-]{3,32}$'),
  display_name text, created_at timestamptz not null default now(), updated_at timestamptz not null default now());
create unique index if not exists admin_profile_username_ci on public.admin_profile (lower(username));

create or replace function public.is_admin() returns boolean language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.admin_profile where user_id = (select auth.uid())); $$;

create table if not exists public.site_settings (
  id smallint primary key default 1 check (id = 1),
  site_title text not null default 'N. Sakthivel | Portfolio',
  theme text not null default 'dark' check (theme in ('dark','light')),
  logo_path text, logo_height smallint not null default 42 check (logo_height between 20 and 120),
  logo_frame text not null default 'none' check (logo_frame in ('none','rounded','circle','square')),
  ns_logo_path text, ns_logo_size smallint not null default 80 check (ns_logo_size between 24 and 400),
  ns_logo_frame text not null default 'rounded' check (ns_logo_frame in ('none','rounded','circle','square')),
  whatsapp_primary text not null default '919865167038' check (whatsapp_primary ~ '^[0-9]{8,15}$'),
  whatsapp_secondary text not null default '918072287578' check (whatsapp_secondary ~ '^[0-9]{8,15}$'),
  content jsonb not null default '{}'::jsonb check (octet_length(content::text) < 500000),
  updated_at timestamptz not null default now());

create table if not exists public.profile_photos (
  id uuid primary key default gen_random_uuid(), path text not null unique,
  alt text not null default '' check (char_length(alt) <= 200),
  is_primary boolean not null default false, sort_order integer not null default 0, created_at timestamptz not null default now());
create unique index if not exists profile_photos_one_primary on public.profile_photos (is_primary) where is_primary;

create table if not exists public.social_links (
  id uuid primary key default gen_random_uuid(),
  platform text not null check (char_length(platform) between 1 and 40),
  url text not null default '' check (url = '' or url ~* '^(https?://|mailto:|tel:)'),
  icon_key text, icon_path text, enabled boolean not null default false, sort_order integer not null default 0,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
  check (not enabled or url <> ''));

create table if not exists public.file_slots (
  slot_key text primary key check (slot_key ~ '^[A-Za-z0-9_-]{1,64}$'),
  bucket text not null check (bucket in ('site-assets','private-docs')),
  path text not null, file_name text not null, mime_type text not null,
  size_bytes integer not null check (size_bytes > 0 and size_bytes <= 8388608),
  is_public boolean generated always as (bucket = 'site-assets') stored,
  updated_at timestamptz not null default now());

create table if not exists public.contact_messages (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 2 and 100),
  email text not null check (char_length(email) <= 254 and email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  phone text not null check (phone ~ '^[0-9+()\-\s]{7,20}$'),
  message text not null check (char_length(message) between 5 and 2000),
  whatsapp_target text check (whatsapp_target in ('primary','secondary')),
  is_read boolean not null default false, ip_hash text, created_at timestamptz not null default now());
create index if not exists contact_messages_created on public.contact_messages (created_at desc);
create index if not exists contact_messages_iphash on public.contact_messages (ip_hash, created_at);

create table if not exists public.activity_log (
  id bigint generated always as identity primary key,
  action text not null check (char_length(action) <= 300), created_at timestamptz not null default now());

do $$ declare t text; begin
  foreach t in array array['admin_profile','site_settings','social_links','file_slots'] loop
    execute format('drop trigger if exists trg_%1$s_updated on public.%1$s', t);
    execute format('create trigger trg_%1$s_updated before update on public.%1$s for each row execute function public.set_updated_at()', t);
  end loop; end $$;

create or replace function public.resolve_login(p_username text) returns text language sql stable security definer set search_path = '' as $$
  select u.email::text from public.admin_profile a join auth.users u on u.id = a.user_id
  where lower(a.username) = lower(trim(p_username)) limit 1; $$;

create or replace function public.submit_contact(p_name text, p_email text, p_phone text, p_message text, p_target text default 'primary')
returns uuid language plpgsql security definer set search_path = '' as $$
declare v_hdr json; v_ip text; v_hash text; v_id uuid;
begin
  begin v_hdr := current_setting('request.headers', true)::json; exception when others then v_hdr := null; end;
  v_ip := coalesce(nullif(trim(split_part(coalesce(v_hdr->>'x-forwarded-for',''), ',', 1)), ''), 'unknown');
  v_hash := encode(sha256(convert_to('sk-contact:' || v_ip, 'UTF8')), 'hex');
  if (select count(*) from public.contact_messages where ip_hash = v_hash and created_at > now() - interval '1 hour') >= 5
     or (select count(*) from public.contact_messages where created_at > now() - interval '1 hour') >= 100
  then raise exception 'rate_limited'; end if;
  insert into public.contact_messages (name, email, phone, message, whatsapp_target, ip_hash)
  values (trim(p_name), lower(trim(p_email)), trim(p_phone), trim(p_message),
          case when p_target in ('primary','secondary') then p_target else 'primary' end, v_hash)
  returning id into v_id;
  return v_id;
end $$;

create or replace function public.set_primary_photo(p_id uuid) returns void language plpgsql security definer set search_path = '' as $$
begin
  if not public.is_admin() then raise exception 'not_authorized'; end if;
  update public.profile_photos set is_primary = false where is_primary;
  update public.profile_photos set is_primary = true where id = p_id;
end $$;

revoke execute on function public.resolve_login(text) from public;
revoke execute on function public.submit_contact(text,text,text,text,text) from public;
revoke execute on function public.set_primary_photo(uuid) from public;
grant execute on function public.resolve_login(text) to anon, authenticated;
grant execute on function public.submit_contact(text,text,text,text,text) to anon, authenticated;
grant execute on function public.set_primary_photo(uuid) to authenticated;

alter table public.admin_profile enable row level security;
alter table public.site_settings enable row level security;
alter table public.profile_photos enable row level security;
alter table public.social_links enable row level security;
alter table public.file_slots enable row level security;
alter table public.contact_messages enable row level security;
alter table public.activity_log enable row level security;

grant usage on schema public to anon, authenticated;
grant select on public.site_settings, public.profile_photos, public.social_links, public.file_slots to anon;
grant select, insert, update, delete on all tables in schema public to authenticated;

drop policy if exists admin_profile_select on public.admin_profile;
drop policy if exists admin_profile_update on public.admin_profile;
create policy admin_profile_select on public.admin_profile for select to authenticated using ((select public.is_admin()) and user_id = (select auth.uid()));
create policy admin_profile_update on public.admin_profile for update to authenticated using ((select public.is_admin()) and user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

drop policy if exists site_settings_read on public.site_settings;
drop policy if exists site_settings_insert on public.site_settings;
drop policy if exists site_settings_update on public.site_settings;
create policy site_settings_read on public.site_settings for select to anon, authenticated using (true);
create policy site_settings_insert on public.site_settings for insert to authenticated with check ((select public.is_admin()));
create policy site_settings_update on public.site_settings for update to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists photos_read on public.profile_photos;
drop policy if exists photos_write on public.profile_photos;
create policy photos_read on public.profile_photos for select to anon, authenticated using (true);
create policy photos_write on public.profile_photos for all to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists social_read on public.social_links;
drop policy if exists social_write on public.social_links;
create policy social_read on public.social_links for select to anon, authenticated using (enabled or (select public.is_admin()));
create policy social_write on public.social_links for all to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists slots_read on public.file_slots;
drop policy if exists slots_write on public.file_slots;
create policy slots_read on public.file_slots for select to anon, authenticated using (is_public or (select public.is_admin()));
create policy slots_write on public.file_slots for all to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists msgs_select on public.contact_messages;
drop policy if exists msgs_update on public.contact_messages;
drop policy if exists msgs_delete on public.contact_messages;
create policy msgs_select on public.contact_messages for select to authenticated using ((select public.is_admin()));
create policy msgs_update on public.contact_messages for update to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));
create policy msgs_delete on public.contact_messages for delete to authenticated using ((select public.is_admin()));

drop policy if exists log_all on public.activity_log;
create policy log_all on public.activity_log for all to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values
  ('site-assets','site-assets',true,8388608,array['image/png','image/jpeg','image/webp','image/svg+xml','application/pdf']),
  ('private-docs','private-docs',false,8388608,array['image/png','image/jpeg','application/pdf'])
on conflict (id) do update set public = excluded.public, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "assets admin select" on storage.objects;
drop policy if exists "assets admin insert" on storage.objects;
drop policy if exists "assets admin update" on storage.objects;
drop policy if exists "assets admin delete" on storage.objects;
drop policy if exists "private admin all" on storage.objects;
create policy "assets admin select" on storage.objects for select to authenticated using (bucket_id = 'site-assets' and (select public.is_admin()));
create policy "assets admin insert" on storage.objects for insert to authenticated with check (bucket_id = 'site-assets' and (select public.is_admin()));
create policy "assets admin update" on storage.objects for update to authenticated using (bucket_id = 'site-assets' and (select public.is_admin())) with check (bucket_id = 'site-assets' and (select public.is_admin()));
create policy "assets admin delete" on storage.objects for delete to authenticated using (bucket_id = 'site-assets' and (select public.is_admin()));
create policy "private admin all" on storage.objects for all to authenticated using (bucket_id = 'private-docs' and (select public.is_admin())) with check (bucket_id = 'private-docs' and (select public.is_admin()));

insert into public.site_settings (id) values (1) on conflict (id) do nothing;
insert into public.social_links (platform, url, icon_key, enabled, sort_order)
select * from (values
  ('GitHub','https://github.com/SakthiOPS','github',true,1),
  ('LinkedIn','https://www.linkedin.com/in/n-sakthivel-cj-a69208376','linkedin',true,2),
  ('WhatsApp','https://wa.me/919865167038','whatsapp',true,3),
  ('Facebook','','facebook',false,4),('Instagram','','instagram',false,5),
  ('YouTube','','youtube',false,6),('X (Twitter)','','x',false,7)
) as v(platform,url,icon_key,enabled,sort_order) where not exists (select 1 from public.social_links);
