-- Vaibhav Uniform & Hosiery Centre: shared catalogue + owner-only management
-- Run this whole file once in Supabase Dashboard -> SQL Editor.

create extension if not exists pgcrypto;

create table if not exists public.products (
  id text primary key default gen_random_uuid()::text,
  name text not null check (char_length(name) between 1 and 90),
  category text not null check (category in ('uniform-boys','uniform-girls','kids-boys','kids-girls','fabric')),
  tag text not null default '',
  price text not null default 'Ask in store',
  description text not null default '',
  images jsonb not null default '[]'::jsonb check (jsonb_typeof(images) = 'array'),
  sort_order integer not null default 100,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.products enable row level security;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;

drop policy if exists "Anyone can view the shop catalogue" on public.products;
create policy "Anyone can view the shop catalogue"
on public.products for select to anon, authenticated using (true);

drop policy if exists "Approved shop owners can add products" on public.products;
create policy "Approved shop owners can add products"
on public.products for insert to authenticated
with check (lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'));

drop policy if exists "Approved shop owners can edit products" on public.products;
create policy "Approved shop owners can edit products"
on public.products for update to authenticated
using (lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'))
with check (lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'));

drop policy if exists "Approved shop owners can remove products" on public.products;
create policy "Approved shop owners can remove products"
on public.products for delete to authenticated
using (lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'));

-- Public image viewing; owner-only image writing.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('catalog-photos','catalog-photos',true,12582912,array['image/jpeg','image/png','image/webp','image/avif'])
on conflict (id) do update set public=true,file_size_limit=12582912,allowed_mime_types=array['image/jpeg','image/png','image/webp','image/avif'];

drop policy if exists "Anyone can view catalogue photos" on storage.objects;
create policy "Anyone can view catalogue photos"
on storage.objects for select to anon, authenticated using (bucket_id = 'catalog-photos');

drop policy if exists "Approved owners can upload catalogue photos" on storage.objects;
create policy "Approved owners can upload catalogue photos"
on storage.objects for insert to authenticated
with check (bucket_id = 'catalog-photos' and lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'));

drop policy if exists "Approved owners can update catalogue photos" on storage.objects;
create policy "Approved owners can update catalogue photos"
on storage.objects for update to authenticated
using (bucket_id = 'catalog-photos' and lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'))
with check (bucket_id = 'catalog-photos' and lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'));

drop policy if exists "Approved owners can delete catalogue photos" on storage.objects;
create policy "Approved owners can delete catalogue photos"
on storage.objects for delete to authenticated
using (bucket_id = 'catalog-photos' and lower(coalesce((select auth.jwt()) ->> 'email', '')) in ('dhruvmutha0106@gmail.com', 'nitinmutha123@gmail.com', 'vidhimutha123@gmail.com'));

-- Seed the five products currently shown on the site.
insert into public.products (id,name,category,tag,price,description,images,sort_order)
values
('s1','School Uniform — Boys','uniform-boys','School essentials','Ask in store','Comfortable school shirts, trousers and everyday uniform essentials.',
 jsonb_build_array('https://dhruv-0106.github.io/Vaibhav-uniforms/assets/vaibhav-boys-uniform.webp','https://images.unsplash.com/photo-1770240366958-9d00bca04e26?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=85&w=2400'),10),
('s2','School Uniform — Girls','uniform-girls','Neat & comfy','Ask in store','School-ready uniform styles for everyday classroom comfort.',
 jsonb_build_array('https://dhruv-0106.github.io/Vaibhav-uniforms/assets/vaibhav-girls-uniform.webp','https://d1c337161ud3pr.cloudfront.net/files%2F58d4d60b-badd-49c0-b599-fe8b4efe3850_School%20kids%203.png'),20),
('s3','Boys Wear','kids-boys','Playful picks','Ask in store','Casual clothing for play, outings and everyday adventures.',
 jsonb_build_array('https://dhruv-0106.github.io/Vaibhav-uniforms/assets/vaibhav-boys-wear.webp','https://images.unsplash.com/photo-1770240366958-9d00bca04e26?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=85&w=2400'),30),
('s4','Girls Wear','kids-girls','Happy outfits','Ask in store','Colourful dresses and comfortable looks for little ones.',
 jsonb_build_array('https://cdn.shopify.com/s/files/1/0277/5374/2476/files/3_Girls_banner_1440_1200x1200.jpg?v=1650056297','https://www.pinkchicken.com/cdn/shop/files/Copy_of_PINK_CHICKEN_NY_3013_94c49955-c326-4b45-8e34.jpg?crop=center&height=2048&v=1789398632&width=2048'),40),
('s5','Uniform Fabrics & Hosiery','fabric','Fabric collection','Ask in store','Explore fabric colours, textures and hosiery essentials.',
 jsonb_build_array('https://images.unsplash.com/photo-1759405327498-9cdb5313d078?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=85&w=2400','https://images.unsplash.com/photo-1771074152971-7dba5f49bf93?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=85&w=2200','https://images.unsplash.com/photo-1775662039200-8e9e4a635367?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=85&w=2200','https://scimportacao.com.br/wp-content/uploads/2025/01/colorful-fabrics-neatly-aligned-traditional-textile-mill-1-scaled.jpg'),50)
on conflict (id) do nothing;

-- Enable Realtime for cross-device catalogue refreshes.
do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename='products') then
    alter publication supabase_realtime add table public.products;
  end if;
end $$;
