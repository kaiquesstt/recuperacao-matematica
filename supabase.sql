-- Cole este comando no Supabase: SQL Editor -> New query -> Run

create table if not exists public.respostas (
  id               bigint generated always as identity primary key,
  enviado_em       timestamptz not null default now(),
  turma            text not null,
  aluno            text not null,
  nivel            text,
  total_atividades int,
  acertos_mc       int,
  total_mc         int,
  respostas        jsonb,
  texto            text
);

-- Segurança: a página pode apenas ENVIAR respostas.
-- Ninguém consegue ler, alterar ou apagar pela página; só o professor, no painel do Supabase.
alter table public.respostas enable row level security;

drop policy if exists "alunos enviam respostas" on public.respostas;
create policy "alunos enviam respostas"
  on public.respostas for insert
  to anon
  with check (true);
