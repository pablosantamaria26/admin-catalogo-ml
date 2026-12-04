-- 04/12/2026 · Marca propia MERCADO LIMPIO (línea goma: secadores y sopapas) reemplaza a Fedata, que Pablo deja de vender.
-- Precios = los del flyer «Todo Goma» (precio de venta que ve el vendedor, igual que el resto del catálogo).
-- Fotos recortadas del mismo flyer (catalogo-fotos/ml_*.jpg, ya en App-Pedidos-ML y admin-catalogo-ml).
-- Presentación: secadores y sopapas comunes heredan la de Fedata (unidad + caja x12); con cabo y sopapón, solo unidad.
--
-- RESPALDO de los 8 Fedata borrados (para volver atrás):
--   FEDATA-SEC-30-N  | Fedata Secador 30 cm Negro | Secadores y palos | 1672 | uc 12 | catalogo-fotos/fedata_sec_negro.jpg
--   7794417001127    | Fedata Secador 30 cm Rojo  | Secadores y palos | 2112 | uc 12 | catalogo-fotos/fedata_sec_rojo.jpg
--   FEDATA-SEC-40-N  | Fedata Secador 40 cm Negro | Secadores y palos | 1832 | uc 12 | catalogo-fotos/fedata_sec_negro.jpg
--   FEDATA-SEC-40-R  | Fedata Secador 40 cm Rojo  | Secadores y palos | 2288 | uc 12 | catalogo-fotos/fedata_sec_rojo.jpg
--   FEDATA-SEC-50-N  | Fedata Secador 50 cm Negro | Secadores y palos | 2848 | uc 12 | catalogo-fotos/fedata_sec_negro.jpg
--   FEDATA-SEC-50-R  | Fedata Secador 50 cm Rojo  | Secadores y palos | 3176 | uc 12 | catalogo-fotos/fedata_sec_rojo.jpg
--   122              | Fedata Sopapa Negra        | Artículos de goma | 1496 | uc 12 | catalogo-fotos/fedata_sopapa_negra.jpg
--   283              | Fedata Sopapa Roja         | Artículos de goma | 1680 | uc 12 | catalogo-fotos/fedata_sopapa_roja.jpg
--   (todos: eventual false, codigo_proveedor null, eans null,
--    venta {"pres":[{"id":"un","sug":[1,6,12],"label":"Unidad","factor":1},{"id":"caja","sug":[1,2,3],"label":"Caja x12","factor":12}]})
begin;
insert into catalogo_visual_productos (codigo, nombre, marca, categoria, mayorista, uc, foto, venta, eventual, codigo_proveedor, eans, updated_at)
select v.codigo, v.nombre, 'Mercado Limpio', v.cat, v.precio, v.uc, 'catalogo-fotos/' || v.foto || '.jpg',
       case when v.uc = 12
            then '{"pres": [{"id": "un", "sug": [1, 6, 12], "label": "Unidad", "factor": 1}, {"id": "caja", "sug": [1, 2, 3], "label": "Caja x12", "factor": 12}]}'::jsonb
            else '{"pres": [{"id": "un", "sug": [1, 6, 12], "label": "Unidad", "factor": 1}]}'::jsonb end,
       false, null, null, now()
from (values
  ('ML-SECADOR-NEGRO-30', 'Mercado Limpio Secador 30 cm Negro', 'Secadores y palos', 1568::numeric, 12, 'ml_secador_negro_30'),
  ('ML-SECADOR-NEGRO-40', 'Mercado Limpio Secador 40 cm Negro', 'Secadores y palos', 1680, 12,         'ml_secador_negro_40'),
  ('ML-SECADOR-NEGRO-50', 'Mercado Limpio Secador 50 cm Negro', 'Secadores y palos', 2104, 12,         'ml_secador_negro_50'),
  ('ML-SECADOR-ROJO-30',  'Mercado Limpio Secador 30 cm Rojo',  'Secadores y palos', 2408, 12,         'ml_secador_rojo_30'),
  ('ML-SECADOR-ROJO-40',  'Mercado Limpio Secador 40 cm Rojo',  'Secadores y palos', 2664, 12,         'ml_secador_rojo_40'),
  ('ML-SECADOR-ROJO-50',  'Mercado Limpio Secador 50 cm Rojo',  'Secadores y palos', 3320, 12,         'ml_secador_rojo_50'),
  ('ML-SOPAPA-NEGRA',     'Mercado Limpio Sopapa Negra',        'Artículos de goma', 1280, 12,         'ml_sopapa_negra'),
  ('ML-SOPAPA-ROJA',      'Mercado Limpio Sopapa Roja',         'Artículos de goma', 1622, 12,         'ml_sopapa_roja'),
  ('ML-SOPAPA-NEGRA-CABO','Mercado Limpio Sopapa Negra c/cabo', 'Artículos de goma', 1608, null,       'ml_sopapa_negra_cabo'),
  ('ML-SOPAPA-ROJA-CABO', 'Mercado Limpio Sopapa Roja c/cabo',  'Artículos de goma', 2000, null,       'ml_sopapa_roja_cabo'),
  ('ML-SOPAPON-GRANDE',   'Mercado Limpio Sopapón Grande',      'Artículos de goma', 2280, null,       'ml_sopapon_grande')
) v(codigo, nombre, cat, precio, uc, foto)
on conflict (codigo) do nothing;

delete from catalogo_visual_productos
where marca = 'Fedata'
  and codigo in ('FEDATA-SEC-30-N','7794417001127','FEDATA-SEC-40-N','FEDATA-SEC-40-R','FEDATA-SEC-50-N','FEDATA-SEC-50-R','122','283');

do $$ begin
  if (select count(*) from catalogo_visual_productos where marca = 'Mercado Limpio') <> 11 then raise exception 'Mercado Limpio tendría que quedar con 11'; end if;
  if (select count(*) from catalogo_visual_productos where marca = 'Fedata') <> 0 then raise exception 'no tendría que quedar ningún Fedata'; end if;
end $$;
commit;
