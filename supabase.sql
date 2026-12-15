create table public.docs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key text not null,
  data jsonb not null,
  u bigint not null default 0,
  primary key (user_id, key)
);

alter table public.docs enable row level security;

create policy "mes documents" on public.docs
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
