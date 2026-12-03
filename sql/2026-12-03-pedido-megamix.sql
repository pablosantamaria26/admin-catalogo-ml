-- 03/12/2026 · Pedido a MegaMix (costos SIN IVA que mandó Pablo). Precio = costo + 21 % IVA, × 1,6. Todo bajo la marca Durax
-- (Pablo: «lo de Lumilagro y Rigolleau va en ese mismo lugar de Durax»). Fotos de MegaMix; la jarra, del sitio de Rigolleau.
--  · 7 altas: 4 termos Lumilagro, jarra Acapulco, vaso pinta 540, vaso Amsterdam 325.
--  · 3 precios corregidos al costo real del pedido (en el programa estaban mal: el hondo forjado con el costo del playo, el
--    Imperial con el del Coraline, y el facetado 330 con el de la lista nueva). Laura corrige el costo en el programa.
begin;
insert into catalogo_visual_productos (codigo, nombre, marca, categoria, mayorista, uc, foto, venta, eventual, codigo_proveedor, eans, updated_at)
select v.codigo, v.nombre, 'Durax', 'Bazar', round(v.costo * 1.21 * 1.6, 2), null, 'catalogo-fotos/' || v.foto || '.jpg',
       '{"pres": [{"id": "un", "sug": [1, 3, 6], "label": "Unidad", "factor": 1}]}'::jsonb, true, v.prov, null, now()
from (values
  ('LUMI-TERMO-SUPERTERMICA-1L', 'Termo Supertérmica 1 L color (Lumilagro)',          5973::numeric, '01130009', 'lumilagro_termo_supertermica_1l'),
  ('LUMI-TERMO-JOVEN-BOCA-1L',   'Termo Joven Boca c/pico vertedor 1 L (Lumilagro)',  9269,          '06710001', 'lumilagro_termo_joven_boca_1l'),
  ('LUMI-TERMO-JOVEN-RIVER-1L',  'Termo Joven River c/pico vertedor 1 L (Lumilagro)', 9269,          '06710002', 'lumilagro_termo_joven_river_1l'),
  ('LUMI-TERMO-AMIGO-1L',        'Termo Amigo c/pico vertedor 1 L (Lumilagro)',       5664,          '06710042', 'lumilagro_termo_amigo_1l'),
  ('RIGO-JARRA-ACAPULCO-1250',   'Jarra Acapulco 1250 ml (Rigolleau)',                2677,          '01130217', 'rigolleau_jarra_acapulco_1250'),
  ('RIGO-VASO-PINTA-540',        'Vaso pinta cervecero 540 ml (Rigolleau)',           1029,          '05960009', 'rigolleau_vaso_pinta_540'),
  ('RIGO-VASO-AMSTERDAM-325',    'Vaso Amsterdam cerveza 325 ml (Rigolleau)',         720,           '05960010', 'rigolleau_vaso_amsterdam_325')
) v(codigo, nombre, costo, prov, foto)
on conflict (codigo) do nothing;

update catalogo_visual_productos c set mayorista = round(v.costo * 1.21 * 1.6, 2), updated_at = now() from (values
  ('DURA-PLATO-HONDO-FORJADO', 699::numeric),
  ('7798118410189',            514),
  ('7798118410486',            617)
) v(codigo, costo) where c.codigo = v.codigo and c.marca = 'Durax';

do $$ begin
  if (select count(*) from catalogo_visual_productos where marca = 'Durax') <> 37 then raise exception 'Durax tendría que quedar con 37'; end if;
end $$;
commit;
