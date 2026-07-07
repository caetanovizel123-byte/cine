-- ============================================================
--  CINE TOP 24hrs — Setup do banco de dados (Supabase)
--  Cole TODO este script no SQL Editor do Supabase e clique em "Run".
-- ============================================================

-- ---------- TABELA: FILMES ----------
create table if not exists public.movies (
  id          text primary key,
  tab         text not null,                       -- 'top' | 'lanc' | 'series'
  position    int  not null,
  title       text not null default '',
  image_url   text not null,
  rating      numeric(3,1) not null default 8.0,
  year        int  not null default 2026,
  badge       text not null default '',
  quality     text not null default '4K',
  updated_at  timestamptz not null default now()
);

-- ---------- TABELA: CATEGORIAS ----------
create table if not exists public.categories (
  id          text primary key,
  position    int  not null,
  cat_label   text not null default '',
  name        text not null default '',
  tag         text not null default '',
  art_class   text not null default '',
  icon        text not null default 'Film',
  image_url   text default null,
  updated_at  timestamptz not null default now()
);

-- ---------- SEGURANÇA (RLS) ----------
-- Leitura liberada para o site; escrita só para usuário logado (admin).
alter table public.movies     enable row level security;
alter table public.categories enable row level security;

drop policy if exists "movies_public_read"  on public.movies;
drop policy if exists "movies_admin_write"  on public.movies;
drop policy if exists "cats_public_read"    on public.categories;
drop policy if exists "cats_admin_write"    on public.categories;

create policy "movies_public_read" on public.movies
  for select using (true);
create policy "movies_admin_write" on public.movies
  for all to authenticated using (true) with check (true);

create policy "cats_public_read" on public.categories
  for select using (true);
create policy "cats_admin_write" on public.categories
  for all to authenticated using (true) with check (true);

-- ---------- STORAGE: bucket de imagens ----------
insert into storage.buckets (id, name, public)
values ('posters', 'posters', true)
on conflict (id) do nothing;

drop policy if exists "posters_public_read"  on storage.objects;
drop policy if exists "posters_admin_insert" on storage.objects;
drop policy if exists "posters_admin_update" on storage.objects;
drop policy if exists "posters_admin_delete" on storage.objects;

create policy "posters_public_read" on storage.objects
  for select using (bucket_id = 'posters');
create policy "posters_admin_insert" on storage.objects
  for insert to authenticated with check (bucket_id = 'posters');
create policy "posters_admin_update" on storage.objects
  for update to authenticated using (bucket_id = 'posters');
create policy "posters_admin_delete" on storage.objects
  for delete to authenticated using (bucket_id = 'posters');

-- ---------- DADOS INICIAIS: FILMES ----------
insert into public.movies (id, tab, position, title, image_url, rating, year, badge, quality) values
  ('top-0','top',0,'','assets/posters/p01.webp',8.4,2026,'EM ALTA','4K HDR'),
  ('top-1','top',1,'','assets/posters/p02.webp',7.9,2026,'EM ALTA','4K'),
  ('top-2','top',2,'','assets/posters/p03.webp',9.1,2026,'EM ALTA','4K'),
  ('top-3','top',3,'','assets/posters/p04.webp',8.7,2026,'SUB','4K HDR'),
  ('top-4','top',4,'','assets/posters/p05.webp',7.6,2026,'DUB','4K'),
  ('top-5','top',5,'','assets/posters/p06.webp',8.2,2026,'TOP 10','4K'),
  ('top-6','top',6,'','assets/posters/p07.webp',9.0,2026,'NOVO','4K HDR'),
  ('top-7','top',7,'','assets/posters/p08.webp',7.8,2026,'HD','4K'),
  ('top-8','top',8,'','assets/posters/p09.webp',8.5,2026,'SUB','4K'),
  ('top-9','top',9,'','assets/posters/p10.webp',8.1,2026,'DUB','4K HDR'),
  ('top-10','top',10,'','assets/posters/p11.webp',7.7,2026,'TOP 10','4K'),
  ('top-11','top',11,'','assets/posters/p12.webp',8.9,2026,'NOVO','4K'),
  ('lanc-0','lanc',0,'','assets/posters/p13.webp',8.4,2026,'EM ALTA','4K HDR'),
  ('lanc-1','lanc',1,'','assets/posters/p14.webp',7.9,2026,'EM ALTA','4K'),
  ('lanc-2','lanc',2,'','assets/posters/p15.webp',9.1,2026,'EM ALTA','4K'),
  ('lanc-3','lanc',3,'','assets/posters/p16.webp',8.7,2026,'SUB','4K HDR'),
  ('lanc-4','lanc',4,'','assets/posters/p17.webp',7.6,2026,'DUB','4K'),
  ('lanc-5','lanc',5,'','assets/posters/p18.webp',8.2,2026,'TOP 10','4K'),
  ('lanc-6','lanc',6,'','assets/posters/p19.webp',9.0,2026,'NOVO','4K HDR'),
  ('lanc-7','lanc',7,'','assets/posters/p20.webp',7.8,2026,'HD','4K'),
  ('lanc-8','lanc',8,'','assets/posters/p21.webp',8.5,2026,'SUB','4K'),
  ('lanc-9','lanc',9,'','assets/posters/p22.webp',8.1,2026,'DUB','4K HDR'),
  ('lanc-10','lanc',10,'','assets/posters/p23.webp',7.7,2026,'TOP 10','4K'),
  ('lanc-11','lanc',11,'','assets/posters/p24.webp',8.9,2026,'NOVO','4K'),
  ('series-0','series',0,'','assets/posters/p25.webp',8.4,2026,'EM ALTA','4K HDR'),
  ('series-1','series',1,'','assets/posters/p26.webp',7.9,2026,'EM ALTA','4K'),
  ('series-2','series',2,'','assets/posters/p27.webp',9.1,2026,'EM ALTA','4K'),
  ('series-3','series',3,'','assets/posters/p28.webp',8.7,2026,'SUB','4K HDR'),
  ('series-4','series',4,'','assets/posters/p29.webp',7.6,2026,'DUB','4K'),
  ('series-5','series',5,'','assets/posters/p30.webp',8.2,2026,'TOP 10','4K'),
  ('series-6','series',6,'','assets/posters/p31.webp',9.0,2026,'NOVO','4K HDR'),
  ('series-7','series',7,'','assets/posters/p32.webp',7.8,2026,'HD','4K'),
  ('series-8','series',8,'','assets/posters/p33.webp',8.5,2026,'SUB','4K'),
  ('series-9','series',9,'','assets/posters/p01.webp',8.1,2026,'DUB','4K HDR'),
  ('series-10','series',10,'','assets/posters/p02.webp',7.7,2026,'TOP 10','4K'),
  ('series-11','series',11,'','assets/posters/p03.webp',8.9,2026,'NOVO','4K')
on conflict (id) do nothing;

-- ---------- DADOS INICIAIS: CATEGORIAS ----------
insert into public.categories (id, position, cat_label, name, tag, art_class, icon) values
  ('esportes-ppv',0,'Esportes','PPV & Lutas','AO VIVO','art-ppv','Boxing'),
  ('esportes-estadios',1,'Esportes','Estadios','HD','art-stadium','Trophy'),
  ('esportes-mundial',2,'Esportes','Esporte Mundial','24/7','art-live','Ball'),
  ('futebol-jogos',3,'Futebol','Todos os Jogos','AO VIVO','art-soccer','Ball'),
  ('streaming-filmes',4,'Streaming','Filmes & Series','4K','art-stream-a','Film'),
  ('streaming-originais',5,'Streaming','Originais Globais','4K HDR','art-stream-b','Stream'),
  ('cinema-preestreia',6,'Cinema','Pre-Estreia','EXCLUSIVO','art-cinema','Film'),
  ('novelas',7,'Novelas','Novelas & Variedade','ABERTOS','art-novelas','Heart'),
  ('noticias',8,'Noticias','Jornais 24h','24H','art-news','News'),
  ('documentario',9,'Documentario','Discovery World','HD','art-doc','Globe')
on conflict (id) do nothing;

-- Fim. Tudo pronto.
