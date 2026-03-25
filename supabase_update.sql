-- Tabela de configuração das lojas (tokens, nomes, etc)
create table if not exists stores_config (
  store_id integer primary key,
  name text,
  enabled boolean default true,
  client_id text,
  client_secret text,
  access_token text,
  refresh_token text,
  token_expires_at bigint,
  updated_at timestamptz default now()
);

alter table stores_config disable row level security;

-- Tabela de SKU details (skuMap persistido)
create table if not exists sku_details_fetched (
  key text primary key,  -- storeId_orderId
  updated_at timestamptz default now()
);

alter table sku_details_fetched disable row level security;
