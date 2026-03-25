-- Tabela de configuração das lojas (tokens, credenciais)
create table if not exists stores_config (
  store_id integer primary key,
  name text,
  enabled boolean default false,
  client_id text,
  client_secret text,
  access_token text,
  refresh_token text,
  token_expires_at bigint,
  updated_at timestamptz default now()
);

alter table stores_config disable row level security;
