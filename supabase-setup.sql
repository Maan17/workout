-- Run this entire script in Supabase: SQL Editor → New query → Run.
-- Each signed-in user can read/write only their own progress row.
create table if not exists public.workout_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  progress jsonb not null default '{"done":{},"logs":{}}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.workout_progress enable row level security;

drop policy if exists "Users can read their own workout progress" on public.workout_progress;
create policy "Users can read their own workout progress"
on public.workout_progress for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own workout progress" on public.workout_progress;
create policy "Users can insert their own workout progress"
on public.workout_progress for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own workout progress" on public.workout_progress;
create policy "Users can update their own workout progress"
on public.workout_progress for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
