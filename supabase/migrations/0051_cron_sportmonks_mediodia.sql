-- ============================================================================
-- Football First — Migración 0051: 2ª corrida diaria de sync-partidos-sportmonks (mediodía)
--
-- Motivo (2026-11-30): las semis de Toluca en la liguilla de Liga MX se crearon en SportMonks
-- después del cron de las 03:30 UTC y no aparecieron en la web hasta correr la sync a mano.
-- Cuando un cruce se define de un día para otro (liguillas, playoffs, copas), una sola corrida
-- nocturna deja hasta ~1 día de atraso. Esta corrida extra a las 15:30 UTC (12:30 de Uruguay)
-- lo reduce a medio día.
--
-- No toca la corrida de las 03:30 UTC (0016): se agrega un job nuevo con otro nombre. La
-- función es idempotente (upsert por proveedor_externo + id_externo), así que correrla 2 veces
-- por día no duplica nada. Costo: ~6-12 llamadas a SportMonks por corrida (el plan da ~2000/h).
--
-- Mismo patrón que 0016: el secreto (x-sync-secret) sale de Supabase Vault por nombre.
--
-- Reversible: select cron.unschedule('sync-partidos-sportmonks-mediodia');
-- ============================================================================

begin;

select cron.schedule(
  'sync-partidos-sportmonks-mediodia',
  '30 15 * * *',
  $cron$
  select net.http_post(
    url     := 'https://thplgzufenxrzegwfxkg.functions.supabase.co/sync-partidos-sportmonks',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-sync-secret', (select decrypted_secret from vault.decrypted_secrets where name = 'sync_functions_secret')
    ),
    body    := '{}'::jsonb,
    timeout_milliseconds := 300000
  );
  $cron$
);

commit;
