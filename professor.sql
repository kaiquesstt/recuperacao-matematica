-- ÁREA DO PROFESSOR
-- 1) Troque SEU_EMAIL_AQUI pelo e-mail que você cadastrou em Authentication -> Users (mantenha as aspas simples).
-- 2) Cole no SQL Editor e clique em Run.

alter table public.respostas
  add column if not exists nota         numeric,
  add column if not exists correcao     jsonb,
  add column if not exists corrigido_em timestamptz;

drop policy if exists "professor ve respostas" on public.respostas;
create policy "professor ve respostas"
  on public.respostas for select
  to authenticated
  using ( (auth.jwt() ->> 'email') = 'SEU_EMAIL_AQUI' );

drop policy if exists "professor corrige" on public.respostas;
create policy "professor corrige"
  on public.respostas for update
  to authenticated
  using ( (auth.jwt() ->> 'email') = 'SEU_EMAIL_AQUI' )
  with check ( (auth.jwt() ->> 'email') = 'SEU_EMAIL_AQUI' );
