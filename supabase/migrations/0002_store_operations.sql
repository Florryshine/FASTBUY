-- FASTBUY store operations. Run only in the dedicated FASTBUY Supabase project.
create extension if not exists pgcrypto;
alter table public.orders add column if not exists paid_at timestamptz;
alter table public.orders add column if not exists updated_at timestamptz not null default now();
alter table public.orders add column if not exists delivery_zone_id uuid;
alter table public.orders add column if not exists currency text not null default 'NGN';
alter table public.orders add column if not exists expires_at timestamptz;
alter table public.orders add constraint orders_payment_status_check check(payment_status in ('pending','paid','failed','refunded')) not valid;
alter table public.orders add constraint orders_order_status_check check(order_status in ('pending','processing','ready','dispatched','delivered','cancelled')) not valid;
create table if not exists public.delivery_zones(id uuid primary key default gen_random_uuid(),state text not null,city text not null,fee_kobo bigint not null default 0 check(fee_kobo>=0),minimum_order_kobo bigint not null default 0 check(minimum_order_kobo>=0),active boolean not null default true,created_at timestamptz not null default now(),unique(state,city));
create table if not exists public.contact_messages(id uuid primary key default gen_random_uuid(),name text not null,email text not null,phone text,message text not null,created_at timestamptz not null default now());
alter table public.contact_messages add column if not exists status text not null default 'new';
alter table public.contact_messages add column if not exists updated_at timestamptz not null default now();
alter table public.contact_messages drop constraint if exists contact_messages_status_check;\nalter table public.contact_messages add constraint contact_messages_status_check check(status in ('new','in_progress','resolved')) not valid;\ncreate index if not exists contact_messages_created_at_idx on public.contact_messages(created_at desc);\ncreate table if not exists public.payment_events(id uuid primary key default gen_random_uuid(),reference text not null,event_type text not null,payload jsonb not null default '{}'::jsonb,created_at timestamptz not null default now(),unique(reference,event_type));
alter table public.delivery_zones enable row level security;alter table public.contact_messages enable row level security;alter table public.payment_events enable row level security;
drop policy if exists "Public reads active delivery zones" on public.delivery_zones;
create policy "Public reads active delivery zones" on public.delivery_zones for select using(active=true);
create index if not exists orders_pending_expiry_idx on public.orders(payment_status,order_status,expires_at);\ninsert into public.categories(name,slug,sort_order) values ('Fresh Food','fresh-food',1),('Food Cupboard','food-cupboard',2),('Meat & Seafood','meat-seafood',3),('Drinks','drinks',4),('Dairy & Eggs','dairy-eggs',5),('Snacks','snacks',6),('Personal Care','personal-care',7),('Home Care','home-care',8) on conflict(slug) do nothing;\n-- Prevent customers from promoting themselves by updating profiles.role through the public API.\nrevoke update on public.profiles from public,anon,authenticated;\ngrant update(full_name,phone) on public.profiles to authenticated;\ncreate or replace function public.handle_new_fastbuy_user() returns trigger language plpgsql security definer set search_path=public,pg_temp as $$
begin insert into public.profiles(id,full_name,role) values(new.id,coalesce(new.raw_user_meta_data->>'full_name',''),'customer') on conflict(id) do nothing;return new;end;$$;
drop trigger if exists on_fastbuy_auth_user_created on auth.users;
create trigger on_fastbuy_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_fastbuy_user();
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('product-images','product-images',true,5242880,array['image/jpeg','image/png','image/webp']) on conflict(id) do update set public=true,file_size_limit=5242880,allowed_mime_types=array['image/jpeg','image/png','image/webp'];
drop policy if exists "Public reads product images" on storage.objects;
create policy "Public reads product images" on storage.objects for select using(bucket_id='product-images');
create or replace function public.create_order_with_items(p_order jsonb,p_items jsonb)
returns table(order_id uuid,order_number text,total_kobo bigint) language plpgsql security definer set search_path=public,pg_temp as $$
declare v_product public.products%rowtype;v_line jsonb;v_qty integer;v_subtotal bigint:=0;v_order_id uuid;v_number text;v_total bigint;v_fee bigint;
begin
 if jsonb_typeof(p_items)<>'array' or jsonb_array_length(p_items)=0 then raise exception 'INVALID_ITEMS';end if;
 for v_line in select value from jsonb_array_elements(p_items) loop
  v_qty:=(v_line->>'quantity')::integer;if v_qty<1 or v_qty>50 then raise exception 'INVALID_QUANTITY';end if;
  select * into v_product from public.products where id=(v_line->>'product_id')::uuid and active=true for update;
  if not found then raise exception 'PRODUCT_UNAVAILABLE';end if;if v_product.stock_quantity<v_qty then raise exception 'STOCK_UNAVAILABLE';end if;
  v_subtotal:=v_subtotal+(v_product.price_kobo*v_qty);
 end loop;
 if v_subtotal<>(p_order->>'subtotal_kobo')::bigint then raise exception 'PRICE_CHANGED';end if;
 v_fee:=(p_order->>'delivery_fee_kobo')::bigint;if v_fee<0 then raise exception 'INVALID_DELIVERY_FEE';end if;v_total:=v_subtotal+v_fee;v_number:=p_order->>'order_number';
 insert into public.orders(order_number,customer_id,email,phone,delivery_name,delivery_address,delivery_city,delivery_state,delivery_notes,subtotal_kobo,delivery_fee_kobo,total_kobo,payment_reference,delivery_zone_id,currency,payment_status,order_status,expires_at)
 values(v_number,nullif(p_order->>'customer_id','')::uuid,p_order->>'email',p_order->>'phone',p_order->>'delivery_name',p_order->>'delivery_address',p_order->>'delivery_city',p_order->>'delivery_state',p_order->>'delivery_notes',v_subtotal,v_fee,v_total,p_order->>'payment_reference',nullif(p_order->>'delivery_zone_id','')::uuid,'NGN','pending','pending',now()+interval '30 minutes') returning id into v_order_id;
 for v_line in select value from jsonb_array_elements(p_items) loop
  v_qty:=(v_line->>'quantity')::integer;select * into v_product from public.products where id=(v_line->>'product_id')::uuid for update;
  update public.products set stock_quantity=stock_quantity-v_qty,updated_at=now() where id=v_product.id;
  insert into public.order_items(order_id,product_id,product_name,unit_price_kobo,quantity,line_total_kobo) values(v_order_id,v_product.id,v_product.name,v_product.price_kobo,v_qty,v_product.price_kobo*v_qty);
 end loop;return query select v_order_id,v_number,v_total;
end;$$;
create or replace function public.cancel_order_and_restore_stock(p_order_id uuid)
returns void language plpgsql security definer set search_path=public,pg_temp as $$
declare v_order public.orders%rowtype;v_item public.order_items%rowtype;
begin select * into v_order from public.orders where id=p_order_id for update;
 if not found or v_order.payment_status='paid' or v_order.order_status='cancelled' then return;end if;
 for v_item in select * from public.order_items where order_id=p_order_id loop if v_item.product_id is not null then update public.products set stock_quantity=stock_quantity+v_item.quantity,updated_at=now() where id=v_item.product_id;end if;end loop;
 update public.orders set order_status='cancelled',payment_status='failed',updated_at=now() where id=p_order_id;
end;$$;
create or replace function public.expire_pending_orders()
returns integer language plpgsql security definer set search_path=public,pg_temp as $$
declare v_order record;v_count integer:=0;
begin for v_order in select id from public.orders where payment_status='pending' and order_status='pending' and expires_at is not null and expires_at<now() for update skip locked loop perform public.cancel_order_and_restore_stock(v_order.id);v_count:=v_count+1;end loop;return v_count;end;$$;
revoke all on function public.create_order_with_items(jsonb,jsonb) from public,anon,authenticated;
revoke all on function public.cancel_order_and_restore_stock(uuid) from public,anon,authenticated;
revoke all on function public.expire_pending_orders() from public,anon,authenticated;
grant execute on function public.create_order_with_items(jsonb,jsonb) to service_role;
grant execute on function public.cancel_order_and_restore_stock(uuid) to service_role;
grant execute on function public.expire_pending_orders() to service_role;
-- Create an Auth account for the owner, then grant admin manually:
-- update public.profiles set role='admin' where id='<AUTH_USER_UUID>';
-- Never expose the service-role key or allow users to change their own role.
