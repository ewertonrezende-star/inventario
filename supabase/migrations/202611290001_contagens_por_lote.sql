-- Inventário Coopsintra: guardar lote por linha de contagem.
-- Executar uma vez no SQL Editor do projeto Supabase do Inventário.
-- O lote é opcional e não altera as tabelas dos outros módulos.

alter table public.inv_contagens
  add column if not exists lote text;

create index if not exists inv_contagens_inventario_artigo_lote_idx
  on public.inv_contagens (inventario_id, codigo_artigo, lote);
