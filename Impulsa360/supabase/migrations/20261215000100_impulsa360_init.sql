-- Impulsa360: tablas iniciales para planes y seguimiento del usuario.
-- Ejecutar únicamente en el proyecto Supabase independiente de Impulsa360.
-- Todas las tablas están protegidas con RLS y los registros pertenecen a auth.uid().

create table if not exists public.impulsa_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  starting_capital numeric(14,2) not null default 0 check (starting_capital >= 0),
  business_focus text not null default 'undecided' check (business_focus in ('services','products','digital','undecided')),
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.impulsa_business_plans (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  name text not null, price numeric(14,2) not null default 0 check (price >= 0),
  variable_cost numeric(14,2) not null default 0 check (variable_cost >= 0),
  fixed_cost numeric(14,2) not null default 0 check (fixed_cost >= 0),
  initial_investment numeric(14,2) not null default 0 check (initial_investment >= 0),
  expected_units integer not null default 0 check (expected_units >= 0), notes text,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.impulsa_tasks (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  task_key text not null, title text not null, completed boolean not null default false, completed_at timestamptz,
  created_at timestamptz not null default now(), unique (user_id, task_key)
);
create table if not exists public.impulsa_suppliers (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  supplier_name text not null, location text, product text not null,
  unit_price numeric(14,2) not null default 0 check (unit_price >= 0),
  shipping_total numeric(14,2) not null default 0 check (shipping_total >= 0),
  minimum_order integer not null default 1 check (minimum_order > 0),
  delivery_days integer check (delivery_days is null or delivery_days >= 0),
  payment_terms text, verification_notes text, created_at timestamptz not null default now()
);
create table if not exists public.impulsa_contacts (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  company_or_person text not null, contact_person text, public_contact text,
  relationship_type text not null default 'Posible cliente', next_step text,
  created_at timestamptz not null default now()
);
create table if not exists public.impulsa_learning_progress (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  lesson_key text not null, completed_at timestamptz not null default now(), unique (user_id, lesson_key)
);

alter table public.impulsa_profiles enable row level security;
alter table public.impulsa_business_plans enable row level security;
alter table public.impulsa_tasks enable row level security;
alter table public.impulsa_suppliers enable row level security;
alter table public.impulsa_contacts enable row level security;
alter table public.impulsa_learning_progress enable row level security;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.impulsa_profiles to authenticated;
grant select, insert, update, delete on public.impulsa_business_plans to authenticated;
grant select, insert, update, delete on public.impulsa_tasks to authenticated;
grant select, insert, update, delete on public.impulsa_suppliers to authenticated;
grant select, insert, update, delete on public.impulsa_contacts to authenticated;
grant select, insert, update, delete on public.impulsa_learning_progress to authenticated;

create policy "Impulsa profiles: own row only" on public.impulsa_profiles for all to authenticated
using ((select auth.uid()) = id) with check ((select auth.uid()) = id);
create policy "Impulsa plans: own rows only" on public.impulsa_business_plans for all to authenticated
using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Impulsa tasks: own rows only" on public.impulsa_tasks for all to authenticated
using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Impulsa suppliers: own rows only" on public.impulsa_suppliers for all to authenticated
using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Impulsa contacts: own rows only" on public.impulsa_contacts for all to authenticated
using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Impulsa learning: own rows only" on public.impulsa_learning_progress for all to authenticated
using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

create index if not exists impulsa_plans_user_created_idx on public.impulsa_business_plans (user_id, created_at desc);
create index if not exists impulsa_suppliers_user_created_idx on public.impulsa_suppliers (user_id, created_at desc);
create index if not exists impulsa_contacts_user_created_idx on public.impulsa_contacts (user_id, created_at desc);
