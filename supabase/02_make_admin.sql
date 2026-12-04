-- Run AFTER inviting natarajansakthivel9@gmail.com (Authentication > Users > Add user > Send invitation).
insert into public.admin_profile (user_id, username, display_name)
select id, 'SakthiOPS', 'N. Sakthivel' from auth.users
where lower(email) = lower('natarajansakthivel9@gmail.com')
on conflict do nothing;

select username, user_id from public.admin_profile;   -- must return exactly 1 row
-- RLS check: every row must show rowsecurity = true
select tablename, rowsecurity from pg_tables where schemaname = 'public' order by 1;
