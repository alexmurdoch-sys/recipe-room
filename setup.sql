-- Run once in a new Supabase project. The random UUID is a bearer secret.
create table public.cookbooks (id uuid primary key, content jsonb not null);
alter table public.cookbooks enable row level security;
revoke all on public.cookbooks from anon, authenticated;
-- Use an RPC instead of granting public table listing.
create function public.read_cookbook(secret uuid) returns jsonb language sql security definer set search_path = '' as $$ select content from public.cookbooks where id=secret $$;
create function public.write_cookbook(secret uuid, payload jsonb) returns void language sql security definer set search_path = '' as $$ insert into public.cookbooks(id,content) values(secret,payload) on conflict(id) do update set content=excluded.content $$;
revoke all on function public.read_cookbook(uuid) from public;
revoke all on function public.write_cookbook(uuid,jsonb) from public;
grant execute on function public.read_cookbook(uuid) to anon;
grant execute on function public.write_cookbook(uuid,jsonb) to anon;
