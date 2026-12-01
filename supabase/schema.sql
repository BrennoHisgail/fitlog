-- FitLog: esquema do Supabase
-- Como usar: Supabase > SQL Editor > New query > colar este arquivo > Run.
--
-- Colunas de controle em toda tabela:
--   user_id            dono do registro (RLS: cada usuário só vê os seus)
--   updated_at         hora da alteração no APARELHO; resolve conflitos (vence a mais recente)
--   deleted_at         exclusão lógica
--   server_updated_at  hora em que o SERVIDOR recebeu a alteração; usada para
--                      baixar "o que mudou desde a última sincronização" sem
--                      depender do relógio do celular.

-- ---------------------------------------------------------------------------
-- Função comum: marca server_updated_at e ignora alterações mais antigas
-- ---------------------------------------------------------------------------
create or replace function public.fitlog_controle_alteracao()
returns trigger
language plpgsql
as $$
begin
  if tg_op = 'UPDATE' and new.updated_at < old.updated_at then
    -- Conflito: o servidor já tem uma versão mais nova. Mantém a atual.
    return old;
  end if;
  -- clock_timestamp() (e não now()) dá um horário diferente para cada linha,
  -- mesmo quando várias chegam no mesmo envio.
  new.server_updated_at := clock_timestamp();
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- Tabelas
-- ---------------------------------------------------------------------------
create table public.exercicios (
  id                uuid primary key,
  user_id           uuid not null default auth.uid() references auth.users (id) on delete cascade,
  nome              text not null,
  grupo_muscular    text not null,
  equipamento       text not null,
  ajustes           text,
  foto_url          text,
  updated_at        timestamptz not null,
  deleted_at        timestamptz,
  server_updated_at timestamptz not null default now()
);

create table public.treinos (
  id                uuid primary key,
  user_id           uuid not null default auth.uid() references auth.users (id) on delete cascade,
  nome              text not null,
  objetivo          text,
  dia_semana        smallint check (dia_semana between 1 and 7),
  ativo             boolean not null default true,
  updated_at        timestamptz not null,
  deleted_at        timestamptz,
  server_updated_at timestamptz not null default now()
);

create table public.academias (
  id                uuid primary key,
  user_id           uuid not null default auth.uid() references auth.users (id) on delete cascade,
  nome              text not null,
  endereco          text,
  latitude          double precision,
  longitude         double precision,
  updated_at        timestamptz not null,
  deleted_at        timestamptz,
  server_updated_at timestamptz not null default now()
);

create table public.treino_exercicios (
  id                uuid primary key,
  user_id           uuid not null default auth.uid() references auth.users (id) on delete cascade,
  treino_id         uuid not null references public.treinos (id),
  exercicio_id      uuid not null references public.exercicios (id),
  ordem             integer not null,
  series            integer not null,
  repeticoes        integer not null,
  updated_at        timestamptz not null,
  deleted_at        timestamptz,
  server_updated_at timestamptz not null default now()
);

create table public.sessoes_treino (
  id                uuid primary key,
  user_id           uuid not null default auth.uid() references auth.users (id) on delete cascade,
  treino_id         uuid not null references public.treinos (id),
  academia_id       uuid references public.academias (id),
  data_hora         timestamptz not null,
  fim               timestamptz,
  duracao_minutos   integer,
  observacoes       text,
  updated_at        timestamptz not null,
  deleted_at        timestamptz,
  server_updated_at timestamptz not null default now()
);

create table public.series_realizadas (
  id                uuid primary key,
  user_id           uuid not null default auth.uid() references auth.users (id) on delete cascade,
  sessao_id         uuid not null references public.sessoes_treino (id),
  exercicio_id      uuid not null references public.exercicios (id),
  numero_serie      integer not null,
  repeticoes        integer,
  carga_kg          numeric(6, 2),
  updated_at        timestamptz not null,
  deleted_at        timestamptz,
  server_updated_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- Triggers, índices e RLS (iguais para as 6 tabelas)
-- ---------------------------------------------------------------------------
do $$
declare
  t text;
begin
  foreach t in array array[
    'exercicios', 'treinos', 'academias',
    'treino_exercicios', 'sessoes_treino', 'series_realizadas'
  ] loop
    execute format(
      'create trigger %1$s_controle before insert or update on public.%1$s
         for each row execute function public.fitlog_controle_alteracao()', t);

    execute format(
      'create index %1$s_sync_idx on public.%1$s (user_id, server_updated_at)', t);

    execute format('alter table public.%1$s enable row level security', t);

    execute format(
      'create policy "%1$s: dono le" on public.%1$s
         for select to authenticated using (user_id = auth.uid())', t);
    execute format(
      'create policy "%1$s: dono cria" on public.%1$s
         for insert to authenticated with check (user_id = auth.uid())', t);
    execute format(
      'create policy "%1$s: dono altera" on public.%1$s
         for update to authenticated
         using (user_id = auth.uid()) with check (user_id = auth.uid())', t);
    -- Sem policy de DELETE: a remoção é sempre lógica (deleted_at).
  end loop;
end;
$$;

-- ---------------------------------------------------------------------------
-- Storage: fotos dos equipamentos (bucket privado)
-- Caminho dos arquivos: <user_id>/<exercicio_id>.jpg
-- ---------------------------------------------------------------------------
insert into storage.buckets (id, name, public)
values ('fotos', 'fotos', false)
on conflict (id) do nothing;

create policy "fotos: dono le" on storage.objects
  for select to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "fotos: dono envia" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "fotos: dono substitui" on storage.objects
  for update to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
