-- ============================================================================
-- Football First — Migración 0052: hora de partido fijada a mano (la sync no la pisa)
--
-- Motivo (2026-11-30): SportMonks cargó las semis de la liguilla de Liga MX (Toluca vs Cruz
-- Azul) con una hora de relleno (00:00 UTC → en la web martes 1/12 y viernes 4/12 21:00 UY)
-- antes de que la liga publicara los horarios. Horarios oficiales (dato de la agencia):
--   ida    Toluca vs Cruz Azul  miércoles 2/12 20:00 México = 23:00 Uruguay = 2026-12-03 02:00 UTC
--   vuelta Cruz Azul vs Toluca  sábado    5/12 21:00 México = 00:00 Uruguay del 6/12 = 2026-12-06 03:00 UTC
-- Cada corrida de `sync-partidos-sportmonks` reescribe `inicio_utc`, así que una corrección a
-- mano sola se perdería a la próxima corrida.
--
-- 1. Columna `partidos.hora_fijada_a_mano`. Con `true`, la sync (`resolverInicio` en
--    `_shared/sportmonks-partido.ts`) conserva el `inicio_utc` de la base; cuando SportMonks
--    trae la misma hora, la sync pone la marca en `false` sola y vuelve a mandar la fuente.
-- 2. Corrige las 2 semis (ids de fixture de SportMonks 19902653 y 19902651).
--
-- ORDEN: aplicar ESTA migración ANTES de deployar la nueva `sync-partidos-sportmonks` (la
-- función nueva lee la columna). Entre la migración y el deploy, una corrida de la función
-- vieja volvería a poner la hora de relleno: deployar enseguida (próximas corridas 00:30 y
-- 12:30 UY).
--
-- Para corregir otro partido en el futuro:
--   update partidos set inicio_utc = '<UTC>', hora_fijada_a_mano = true where id = '<uuid>';
-- Reversible: alter table partidos drop column hora_fijada_a_mano; (y la sync vuelve a mandar).
-- ============================================================================

begin;

alter table partidos
  add column hora_fijada_a_mano boolean not null default false;

comment on column partidos.hora_fijada_a_mano is
  'true = inicio_utc corregido a mano; la sync de SportMonks no lo pisa hasta que la fuente traiga la misma hora (0052).';

update partidos
   set inicio_utc = '2026-12-03 02:00:00+00', hora_fijada_a_mano = true
 where proveedor_externo = 'sportmonks' and id_externo = '19902653';  -- ida: Toluca vs Cruz Azul

update partidos
   set inicio_utc = '2026-12-06 03:00:00+00', hora_fijada_a_mano = true
 where proveedor_externo = 'sportmonks' and id_externo = '19902651';  -- vuelta: Cruz Azul vs Toluca

-- Las 2 filas tienen que existir: si no, se aborta todo.
do $$
begin
  if (select count(*) from partidos
       where proveedor_externo = 'sportmonks' and id_externo in ('19902653', '19902651')
         and hora_fijada_a_mano) <> 2 then
    raise exception 'No se encontraron las 2 semis de Toluca: nada aplicado.';
  end if;
end $$;

commit;
