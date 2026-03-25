-- Tabela de pedidos (cache por loja)
create table if not exists orders (
  id bigint primary key,          -- id do pedido no Bling
  store_id integer not null,      -- id da loja no dashboard (1-4)
  numero integer,
  data date,
  total numeric,
  total_produtos numeric,
  situacao_id integer,
  contato_nome text,
  loja_bling_id bigint,
  raw jsonb,                      -- objeto completo do pedido
  updated_at timestamptz default now()
);

create index if not exists orders_store_data on orders(store_id, data);
create index if not exists orders_situacao on orders(situacao_id);

-- Tabela de produtos (custo + estoque)
create table if not exists products (
  product_id bigint primary key,  -- id do produto no Bling
  sku text,
  name text,
  cost numeric,
  stock integer,
  stock_status text,
  updated_at timestamptz default now()
);

create index if not exists products_sku on products(sku);

-- Tabela de detalhes de pedidos (itens/SKUs)
create table if not exists order_items (
  order_id bigint references orders(id) on delete cascade,
  sku text,
  name text,
  product_id bigint,
  qty numeric,
  valor numeric,
  primary key (order_id, sku)
);

create index if not exists order_items_sku on order_items(sku);

-- Desabilitar RLS (acesso livre via anon key — só você usa)
alter table orders disable row level security;
alter table products disable row level security;
alter table order_items disable row level security;
