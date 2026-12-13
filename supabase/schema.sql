-- Run this once in the Supabase SQL Editor for the Frame project.
create table if not exists public.frame_movies (
  user_id uuid not null references auth.users (id) on delete cascade,
  movie_id text not null,
  movie jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, movie_id)
);

alter table public.frame_movies enable row level security;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.frame_movies to authenticated;

drop policy if exists "Users can read their Frame movies" on public.frame_movies;
create policy "Users can read their Frame movies"
  on public.frame_movies for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can add their Frame movies" on public.frame_movies;
create policy "Users can add their Frame movies"
  on public.frame_movies for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their Frame movies" on public.frame_movies;
create policy "Users can update their Frame movies"
  on public.frame_movies for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete their Frame movies" on public.frame_movies;
create policy "Users can delete their Frame movies"
  on public.frame_movies for delete to authenticated
  using ((select auth.uid()) = user_id);
