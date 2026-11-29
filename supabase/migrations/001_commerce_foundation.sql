begin;
create table public.private_access_requests(id uuid primary key default gen_random_uuid(),email text not null unique,consent boolean not null check(consent),created_at timestamptz not null default now());
create table public.products(id uuid primary key default gen_random_uuid(),slug text not null unique,name text not null,description text not null default '',active boolean not null default false);
create table public.product_variants(id uuid primary key default gen_random_uuid(),product_id uuid not null references public.products(id),sku text not null unique,price_minor bigint not null check(price_minor>=0),currency text not null check(currency ~ '^[A-Z]{3}$'),stock integer not null default 0 check(stock>=0));
alter table public.private_access_requests enable row level security;
alter table public.products enable row level security;
alter table public.product_variants enable row level security;
revoke all on public.private_access_requests,public.products,public.product_variants from anon,authenticated;
commit;