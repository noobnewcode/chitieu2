create table public.profiles (user_id uuid primary key references auth.users(id) on delete cascade, display_name varchar(100) not null, avatar_url text, created_at timestamptz not null default now());
create table public.user_settings (user_id uuid primary key references auth.users(id) on delete cascade, preferences jsonb not null default '{"theme":"system","accent":"#059669","radius":16,"density":"comfortable","currency":"VND"}'::jsonb);
alter table public.profiles enable row level security;
alter table public.user_settings enable row level security;
create policy own_profile on public.profiles for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy own_settings on public.user_settings for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
