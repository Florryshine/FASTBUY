-- Simple FASTBUY inventory ledger and paid-sales accounting.
alter table public.products add column if not exists cost_price_kobo bigint not null default 0 check(cost_price_kobo>=0);
alter table public.order_items add column if not exists unit_cost_kobo bigint not null default 0 check(unit_cost_kobo>=0);

create table if not exists public.stock_receipts(
 id uuid primary key default gen_random_uuid(),
 product_id uuid not null references public.products(id),
 quantity integer not null check(quantity>0),
 unit_cost_kobo bigint not null check(unit_cost_kobo>=0),
 note text,
 created_at timestamptz not null default now()
);
create table if not exists public.inventory_movements(
 id uuid primary key default gen_random_uuid(),
 product_id uuid not null references public.products(id),
 movement_type text not null check(movement_type in ('stock_in','sale','adjustment')),
 quantity integer not null check(quantity>0),
 unit_cost_kobo bigint not null default 0 check(unit_cost_kobo>=0),
 unit_price_kobo bigint not null default 0 check(unit_price_kobo>=0),
 stock_receipt_id uuid references public.stock_receipts(id),
 order_id uuid references public.orders(id),
 order_item_id uuid references public.order_items(id),
 note text,
 created_at timestamptz not null default now(),
 constraint inventory_movement_source_check check(
  (movement_type='stock_in' and stock_receipt_id is not null and order_id is null) or
  (movement_type='sale' and order_id is not null and order_item_id is not null and stock_receipt_id is null) or
  (movement_type='adjustment' and stock_receipt_id is null and order_id is null)
 )
);
create unique index if not exists inventory_sale_once_idx on public.inventory_movements(order_item_id) where movement_type='sale';
create index if not exists inventory_movements_product_date_idx on public.inventory_movements(product_id,created_at desc);
create index if not exists stock_receipts_product_date_idx on public.stock_receipts(product_id,created_at desc);
alter table public.stock_receipts enable row level security;
alter table public.inventory_movements enable row level security;

create or replace function public.snapshot_order_item_cost() returns trigger
language plpgsql security definer set search_path=public,pg_temp as $$
begin
 select cost_price_kobo into new.unit_cost_kobo from public.products where id=new.product_id;
 return new;
end;$$;
drop trigger if exists order_item_cost_snapshot on public.order_items;
create trigger order_item_cost_snapshot before insert on public.order_items
for each row execute procedure public.snapshot_order_item_cost();

create or replace function public.record_paid_order_inventory() returns trigger
language plpgsql security definer set search_path=public,pg_temp as $$
declare v_item public.order_items%rowtype;
begin
 if new.payment_status='paid' and old.payment_status is distinct from 'paid' and new.order_status<>'cancelled' then
  for v_item in select * from public.order_items where order_id=new.id loop
   insert into public.inventory_movements(product_id,movement_type,quantity,unit_cost_kobo,unit_price_kobo,order_id,order_item_id,note)
   values(v_item.product_id,'sale',v_item.quantity,v_item.unit_cost_kobo,v_item.unit_price_kobo,new.id,v_item.id,'Paid order '||new.order_number)
   on conflict(order_item_id) where movement_type='sale' do nothing;
  end loop;
 end if;
 return new;
end;$$;
drop trigger if exists orders_record_paid_inventory on public.orders;
create trigger orders_record_paid_inventory after update of payment_status on public.orders
for each row execute procedure public.record_paid_order_inventory();

create or replace function public.receive_stock(p_product_id uuid,p_quantity integer,p_unit_cost_kobo bigint,p_note text default null)
returns uuid language plpgsql security definer set search_path=public,pg_temp as $$
declare v_receipt_id uuid;
begin
 if p_quantity is null or p_quantity<1 or p_quantity>1000000 then raise exception 'Quantity must be between 1 and 1,000,000'; end if;
 if p_unit_cost_kobo is null or p_unit_cost_kobo<0 then raise exception 'Invalid unit cost'; end if;
 update public.products set
  stock_quantity=stock_quantity+p_quantity,
  cost_price_kobo=case when stock_quantity+p_quantity=0 then p_unit_cost_kobo else ((stock_quantity*cost_price_kobo)+(p_quantity*p_unit_cost_kobo))/(stock_quantity+p_quantity) end,
  updated_at=now()
 where id=p_product_id;
 if not found then raise exception 'Product not found'; end if;
 insert into public.stock_receipts(product_id,quantity,unit_cost_kobo,note)
 values(p_product_id,p_quantity,p_unit_cost_kobo,nullif(trim(p_note),''))
 returning id into v_receipt_id;
 insert into public.inventory_movements(product_id,movement_type,quantity,unit_cost_kobo,stock_receipt_id,note)
 values(p_product_id,'stock_in',p_quantity,p_unit_cost_kobo,v_receipt_id,nullif(trim(p_note),''));
 return v_receipt_id;
end;$$;
revoke all on function public.receive_stock(uuid,integer,bigint,text) from public,anon,authenticated;
grant execute on function public.receive_stock(uuid,integer,bigint,text) to service_role;

-- Aggregate views keep dashboard totals correct even when the movement history grows.
create or replace view public.inventory_product_summary as
select p.id as product_id,
 coalesce(sum(m.quantity) filter(where m.movement_type='stock_in'),0)::bigint as received_quantity,
 coalesce(sum(m.quantity) filter(where m.movement_type='sale'),0)::bigint as sold_quantity,
 coalesce(sum(m.quantity*m.unit_price_kobo) filter(where m.movement_type='sale'),0)::bigint as sales_kobo,
 coalesce(sum(m.quantity*m.unit_cost_kobo) filter(where m.movement_type='sale'),0)::bigint as cost_of_goods_sold_kobo,
 coalesce(sum(m.quantity*(m.unit_price_kobo-m.unit_cost_kobo)) filter(where m.movement_type='sale'),0)::bigint as gross_profit_kobo
from public.products p left join public.inventory_movements m on m.product_id=p.id
group by p.id;
revoke all on public.inventory_product_summary from public,anon,authenticated;
grant select on public.inventory_product_summary to service_role;
revoke all on function public.snapshot_order_item_cost() from public,anon,authenticated;
revoke all on function public.record_paid_order_inventory() from public,anon,authenticated;
