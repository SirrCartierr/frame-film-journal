-- Frame film journal: per-user cloud storage for a static GitHub Pages app.
-- Run this once in Supabase Dashboard → SQL Editor.

create table if not exists public.movie_entries (
  user_id uuid not null references auth.users (id) on delete cascade,
  id text not null,
  title text not null,
  year integer,
  genres text[] not null default '{}',
  status text not null default 'watchlist' check (status in ('watchlist', 'watched')),
  favorite boolean not null default false,
  reason text not null default '',
  rating smallint not null default 0 check (rating between 0 and 5),
  watched_at date,
  poster text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  primary key (user_id, id)
);

alter table public.movie_entries enable row level security;

drop policy if exists "Users read their own film entries" on public.movie_entries;
create policy "Users read their own film entries"
  on public.movie_entries for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users add their own film entries" on public.movie_entries;
create policy "Users add their own film entries"
  on public.movie_entries for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users update their own film entries" on public.movie_entries;
create policy "Users update their own film entries"
  on public.movie_entries for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users remove their own film entries" on public.movie_entries;
create policy "Users remove their own film entries"
  on public.movie_entries for delete to authenticated
  using ((select auth.uid()) = user_id);

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.movie_entries to authenticated;
