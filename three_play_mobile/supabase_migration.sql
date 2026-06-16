-- ============================================================
-- 3play Supabase Schema
-- Run this in your Supabase project: SQL Editor → New query
-- ============================================================

-- 1. PROFILES TABLE
create table if not exists public.profiles (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid references auth.users(id) on delete cascade not null unique,
  display_name  text not null,
  bio           text,
  location      text,
  age           int,
  orientation   text,
  looking_for   text,
  photos        text[],           -- array of image URLs
  role          text default 'SINGLE' check (role in ('SINGLE','COUPLE')),
  created_at    timestamptz default now(),
  updated_at    timestamptz default now()
);

-- 2. SWIPES TABLE
create table if not exists public.swipes (
  id          uuid primary key default gen_random_uuid(),
  swiper_id   uuid references public.profiles(id) on delete cascade not null,
  swiped_id   uuid references public.profiles(id) on delete cascade not null,
  liked       boolean not null,
  created_at  timestamptz default now(),
  unique (swiper_id, swiped_id)
);

-- 3. MATCHES TABLE
create table if not exists public.matches (
  id           uuid primary key default gen_random_uuid(),
  profile1_id  uuid references public.profiles(id) on delete cascade not null,
  profile2_id  uuid references public.profiles(id) on delete cascade not null,
  created_at   timestamptz default now(),
  unique (profile1_id, profile2_id)
);

-- 4. MESSAGES TABLE
create table if not exists public.messages (
  id          uuid primary key default gen_random_uuid(),
  match_id    uuid references public.matches(id) on delete cascade not null,
  sender_id   uuid references public.profiles(id) on delete cascade not null,
  content     text not null,
  created_at  timestamptz default now()
);

-- ============================================================
-- AUTOMATIC MATCH TRIGGER
-- When both users swipe right on each other, a match is created
-- ============================================================
create or replace function public.handle_new_swipe()
returns trigger
language plpgsql
security definer
as $$
begin
  -- Only act on a right-swipe (like)
  if new.liked = true then
    -- Check if the other person already liked us
    if exists (
      select 1 from public.swipes
      where swiper_id = new.swiped_id
        and swiped_id = new.swiper_id
        and liked = true
    ) then
      -- Create match, ordering IDs so pair is always unique
      insert into public.matches (profile1_id, profile2_id)
      values (
        least(new.swiper_id, new.swiped_id),
        greatest(new.swiper_id, new.swiped_id)
      )
      on conflict do nothing;
    end if;
  end if;
  return new;
end;
$$;

drop trigger if exists on_swipe_insert on public.swipes;
create trigger on_swipe_insert
  after insert on public.swipes
  for each row execute function public.handle_new_swipe();

-- ============================================================
-- ROW LEVEL SECURITY (RLS)
-- ============================================================

alter table public.profiles  enable row level security;
alter table public.swipes    enable row level security;
alter table public.matches   enable row level security;
alter table public.messages  enable row level security;

-- PROFILES
create policy "Profiles are viewable by everyone"
  on public.profiles for select using (true);

create policy "Users can insert their own profile"
  on public.profiles for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own profile"
  on public.profiles for update
  using (auth.uid() = user_id);

-- SWIPES
create policy "Users can insert their own swipes"
  on public.swipes for insert
  with check (
    swiper_id = (select id from public.profiles where user_id = auth.uid())
  );

create policy "Users can view their own swipes"
  on public.swipes for select
  using (
    swiper_id = (select id from public.profiles where user_id = auth.uid())
  );

-- MATCHES
create policy "Users can view matches they belong to"
  on public.matches for select
  using (
    profile1_id = (select id from public.profiles where user_id = auth.uid())
    or
    profile2_id = (select id from public.profiles where user_id = auth.uid())
  );

-- MESSAGES
create policy "Users can view messages in their matches"
  on public.messages for select
  using (
    match_id in (
      select id from public.matches
      where profile1_id = (select id from public.profiles where user_id = auth.uid())
         or profile2_id = (select id from public.profiles where user_id = auth.uid())
    )
  );

create policy "Users can send messages in their matches"
  on public.messages for insert
  with check (
    sender_id = (select id from public.profiles where user_id = auth.uid())
    and
    match_id in (
      select id from public.matches
      where profile1_id = (select id from public.profiles where user_id = auth.uid())
         or profile2_id = (select id from public.profiles where user_id = auth.uid())
    )
  );

-- ============================================================
-- REALTIME  (enable for messages so chat works live)
-- ============================================================
alter publication supabase_realtime add table public.messages;
alter publication supabase_realtime add table public.matches;
