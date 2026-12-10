create table if not exists public.rajab_days (
  user_id uuid not null references auth.users(id) on delete cascade,
  day smallint not null check (day between 1 and 30),
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

alter table public.rajab_days enable row level security;

create policy "Users view their own Rajab rows"
on public.rajab_days for select
using (auth.uid() = user_id);

create policy "Users insert their own Rajab rows"
on public.rajab_days for insert
with check (auth.uid() = user_id);

create policy "Users update their own Rajab rows"
on public.rajab_days for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Users delete their own Rajab rows"
on public.rajab_days for delete
using (auth.uid() = user_id);
