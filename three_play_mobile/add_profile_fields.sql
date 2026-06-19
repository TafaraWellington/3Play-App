-- Alter public.profiles table to support extra profile details
alter table public.profiles add column if not exists is_verified boolean default false;
alter table public.profiles add column if not exists interests text[] default '{}';
alter table public.profiles add column if not exists basics jsonb default '{}'::jsonb;
alter table public.profiles add column if not exists spotify_anthem jsonb default null;
