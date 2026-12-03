-- 03/12/2026 · Durax (vidrio, incluye lo de Rigolleau): códigos de barras además del código de Durax, y 19 artículos nuevos.
--  · Pablo subió Durax.xlsx (costos del programa, con IVA) y el Admin no reconocía nada: el catálogo tenía solo el código de
--    la lista de Durax (07960xxx) y el archivo trae códigos de barras. Pidió dejar los dos («doble comparación»).
--  · Columna nueva `eans` (text[]): el importador del Admin busca también esos códigos de barras en cada renglón.
--  · Dudosos (nombre/foto del catálogo ≠ código de Durax): «Vaso alto suelto» = Coraline largo (por nombre y foto; el código
--    07960083 de Durax es Vaso Tango) y «Coraline corto pack x6» = Coraline (el 07960067 es el pack Imperial). Tango e
--    Imperial pack quedan como artículos nuevos. Los precios de los 10 existentes NO se tocan acá: se aplican desde el Admin.
--  · Nuevos: precio = costo con IVA × 1,6 (regla de Durax sin volver a sumar IVA). Misma forma que los Durax existentes.
begin;
alter table catalogo_visual_productos add column if not exists eans text[];

update catalogo_visual_productos c set eans = v.e, updated_at = now() from (values
  ('DURA-PLATO-HONDO-COSMOS',            array['7798118410097']),
  ('DURA-PLATO-PLAYO-COSMO',             array['7798118413425']),
  ('DURA-PLATO-PLAYO-FORJADO',           array['7798118416006']),
  ('DURA-PLATO-HONDO-FORJADO',           array['7798118410226','7798118416013']),
  ('DURA-VASO-CORTO-SUELTO',             array['7798118413333']),
  ('DURA-VASO-ALTO-SUELTO',              array['7798118410172']),
  ('DURA-VASOS-CORALINE-ALTO-PACK-X-6',  array['7798118411162']),
  ('DURA-VASOS-CORALINE-CORTO-PACK-X-',  array['7798118411773']),
  ('DURA-ENSALADERA-FIRENZE',            array['7798118414552']),
  ('DURA-CHOPP-PACK-X-2-CANECAS-DUO-3',  array['7798118415283'])
) v(codigo, e) where c.codigo = v.codigo;

insert into catalogo_visual_productos (codigo, nombre, marca, categoria, mayorista, uc, foto, venta, eventual, codigo_proveedor, eans, updated_at)
select v.codigo, v.nombre, 'Durax', 'Bazar', round(v.costo * 1.6, 2), null,
       coalesce(v.foto, 'catalogo-fotos/durax_sin_foto.jpg'),
       '{"pres": [{"id": "un", "sug": [1, 3, 6], "label": "Unidad", "factor": 1}]}'::jsonb,
       true, v.prov, case when v.codigo ~ '^\d{13}$' then array[v.codigo] else null end, now()
from (values
  ('DURA-COPA-VINO',   'Copa vino',                     1799::numeric, '1219',          null),
  ('DURA-VASO-BERLIN', 'Vaso Berlín',                   2560,          '2023',          null),
  ('7798118410134',    'Plato playo Fénix',             684,           '7798118410134', null),
  ('7798118410141',    'Plato hondo Fénix',             684,           '7798118410141', null),
  ('7798118410189',    'Vaso corto Imperial',           671.55,        '7798118410189', null),
  ('7798118410332',    'Vaso largo Tango',              726.18,        '7798118410332', null),
  ('7798118410462',    'Vaso facetado 400 ml',          813.06,        '7798118410462', null),
  ('7798118410486',    'Vaso facetado largo 330 cc',    821.59,        '7798118410486', null),
  ('7798118410752',    'Vaso largo Nilda',              871.2,         '7798118410752', null),
  ('7798118411766',    'Vasos Imperial corto pack x 6', 4430.77,       '7798118411766', null),
  ('7798118412510',    'Vaso Pampa',                    871.2,         '7798118412510', 'catalogo-fotos/durax_vaso_pampa.jpg'),
  ('7798118415009',    'Plato playo Orquídea',          828.58,        '7798118415009', null),
  ('7798118415016',    'Plato hondo Orquídea',          828.58,        '7798118415016', null),
  ('7798118419120',    'Ensaladera Roma',               2551.35,       '7798118419120', null),
  ('7798376873337',    'Vaso Jumbo 1200 ml',            1999,          '7798376873337', null),
  ('7798376873375',    'Vaso Temple',                   1799,          '7798376873375', null),
  ('7798376873764',    'Vaso fernetero Boca',           2756,          '7798376873764', null),
  ('7798376873771',    'Vaso fernetero River',          2756,          '7798376873771', null),
  ('7798376874891',    'Vaso Cordobés',                 3520,          '7798376874891', null)
) v(codigo, nombre, costo, prov, foto)
on conflict (codigo) do nothing;

-- Controles: si algo no da, no queda nada aplicado.
do $$ begin
  if (select count(*) from catalogo_visual_productos where marca = 'Durax') <> 29 then raise exception 'Durax tendría que tener 29 artículos'; end if;
  if (select count(*) from catalogo_visual_productos where marca = 'Durax' and eans is not null) <> 27 then raise exception 'faltan códigos de barras'; end if;
end $$;
commit;
