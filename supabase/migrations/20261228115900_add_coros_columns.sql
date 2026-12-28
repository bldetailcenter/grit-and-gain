-- Aplicada en Supabase el 28-12-2026 (migración add_coros_columns)
alter table public.runs add column if not exists coros_id text;
alter table public.workouts add column if not exists coros_id text, add column if not exists duration_minutes numeric, add column if not exists avg_hr integer, add column if not exists calories integer;
create unique index if not exists runs_user_coros_id_key on public.runs (user_id, coros_id);
create unique index if not exists workouts_user_coros_id_key on public.workouts (user_id, coros_id);
