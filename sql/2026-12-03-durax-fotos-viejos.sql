-- 03/12/2026 · Fotos de MegaMix (fondo blanco, mismo código de Durax) para los Durax que ya estaban (pedido de Pablo).
--  · El Coraline de MegaMix (código oficial 07960108 / 07960051) tiene dibujo de arcos; las fotos viejas mostraban rombos.
--  · El pack x2 de chopp es el SANTA FE (código Durax 07960146 y «Durax Chopp santa fe x 2» en el programa); la foto y el
--    nombre viejos decían «Canecas Duo»: se corrige el nombre también.
--  · El «Coraline corto pack x6» conserva su foto: MegaMix no tiene un pack Coraline 250.
begin;
update catalogo_visual_productos c set foto = 'catalogo-fotos/' || v.f || '.jpg', updated_at = now() from (values
  ('DURA-PLATO-HONDO-COSMOS',           'durax_plato_hondo_cosmos_mm'),
  ('DURA-PLATO-PLAYO-COSMO',            'durax_plato_playo_cosmo_mm'),
  ('DURA-PLATO-PLAYO-FORJADO',          'durax_plato_playo_forjado_mm'),
  ('DURA-PLATO-HONDO-FORJADO',          'durax_plato_hondo_forjado_mm'),
  ('DURA-VASO-CORTO-SUELTO',            'durax_vaso_coraline_250_mm'),
  ('DURA-VASO-ALTO-SUELTO',             'durax_vaso_coraline_350_mm'),
  ('DURA-VASOS-CORALINE-ALTO-PACK-X-6', 'durax_coraline_350_pack_mm'),
  ('DURA-ENSALADERA-FIRENZE',           'durax_ensaladera_firenze_mm'),
  ('DURA-CHOPP-PACK-X-2-CANECAS-DUO-3', 'durax_chopp_santa_fe_x2_mm')
) v(codigo, f) where c.codigo = v.codigo and c.marca = 'Durax';
update catalogo_visual_productos set nombre = 'Chopp Santa Fe pack x 2 - 473 cc', updated_at = now() where codigo = 'DURA-CHOPP-PACK-X-2-CANECAS-DUO-3';
do $$ begin
  if (select count(*) from catalogo_visual_productos where marca = 'Durax' and foto like '%\_mm.jpg') <> 9 then raise exception 'tendrían que ser 9 fotos nuevas'; end if;
end $$;
commit;
