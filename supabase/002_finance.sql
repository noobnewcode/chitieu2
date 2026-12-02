create table public.finance_data (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null check (jsonb_typeof(payload) = 'object'));
alter table public.finance_data enable row level security;
create policy own_finance on public.finance_data for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
