create table if not exists public.candidate_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '' check (char_length(full_name) <= 120),
  journey_type text not null default '' check (
    journey_type = '' or journey_type in ('student', 'recent_graduate', 'laid_off', 'career_transition')
  ),
  target_role text not null default '' check (char_length(target_role) <= 160),
  location text not null default '' check (char_length(location) <= 160),
  headline text not null default '' check (char_length(headline) <= 600),
  skills text[] not null default '{}',
  consent boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.candidate_profiles enable row level security;

create policy "Candidates read their own profile"
  on public.candidate_profiles for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Candidates create their own profile"
  on public.candidate_profiles for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Candidates update their own profile"
  on public.candidate_profiles for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create index candidate_profiles_journey_type_idx on public.candidate_profiles (journey_type);

