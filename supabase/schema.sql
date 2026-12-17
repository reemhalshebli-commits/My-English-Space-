-- My English Space: run in Supabase SQL Editor
create extension if not exists pgcrypto;
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  preferred_language text not null default 'ar',
  current_level text not null default 'A1' check (current_level in ('A1','A2','B1','B2')),
  plan text not null default 'free' check (plan in ('free','plus','premium')),
  created_at timestamptz not null default now()
);
create table if not exists public.stories (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  level text not null check (level in ('A1','A2','B1','B2')),
  topic text not null,
  description text not null default '',
  content jsonb not null default '[]'::jsonb,
  vocabulary jsonb not null default '[]'::jsonb,
  quiz jsonb not null default '{}'::jsonb,
  published boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.user_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  story_id uuid not null references public.stories(id) on delete cascade,
  completed boolean not null default false,
  score integer check (score between 0 and 100),
  updated_at timestamptz not null default now(),
  unique(user_id, story_id)
);
create table if not exists public.favorites (
  user_id uuid not null references auth.users(id) on delete cascade,
  story_id uuid not null references public.stories(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key(user_id, story_id)
);
create table if not exists public.vocabulary_saved (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  word text not null,
  meaning text not null,
  created_at timestamptz not null default now(),
  unique(user_id, word)
);
alter table public.profiles enable row level security;
alter table public.stories enable row level security;
alter table public.user_progress enable row level security;
alter table public.favorites enable row level security;
alter table public.vocabulary_saved enable row level security;
create policy "Public can read published stories" on public.stories for select using (published = true);
create policy "Users read own profile" on public.profiles for select using (auth.uid() = id);
create policy "Users update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Users manage own progress" on public.user_progress for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own favorites" on public.favorites for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own vocabulary" on public.vocabulary_saved for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name)
  values (new.id, coalesce(new.raw_user_meta_data->>'full_name',''));
  return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();
