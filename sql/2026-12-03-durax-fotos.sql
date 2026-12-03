-- 03/12/2026 · Fotos de 12 artículos Durax/Rigolleau nuevos, sacadas del catálogo de MegaMix (el proveedor del pedido,
-- partners.megamix.com.ar). Solo cambia la columna foto; los archivos ya están en App-Pedidos-ML y admin-catalogo-ml.
begin;
update catalogo_visual_productos c set foto = 'catalogo-fotos/' || v.f || '.jpg', updated_at = now() from (values
  ('7798118410134',    'durax_plato_playo_fenix'),
  ('7798118410141',    'durax_plato_hondo_fenix'),
  ('7798118410189',    'durax_vaso_imperial'),
  ('7798118410332',    'durax_vaso_tango'),
  ('7798118410462',    'durax_vaso_facetado_400'),
  ('7798118410486',    'durax_vaso_facetado_330'),
  ('7798118410752',    'durax_vaso_nilda'),
  ('7798118411766',    'durax_imperial_pack_x6'),
  ('7798118412510',    'durax_vaso_pampa_2'),
  ('7798118415009',    'durax_plato_playo_orquidea'),
  ('7798118415016',    'durax_plato_hondo_orquidea'),
  ('DURA-VASO-BERLIN', 'rigolleau_chopp_berlin')
) v(codigo, f) where c.codigo = v.codigo and c.marca = 'Durax';
do $$ begin
  if (select count(*) from catalogo_visual_productos where marca = 'Durax' and foto = 'catalogo-fotos/durax_sin_foto.jpg') <> 7 then raise exception 'tendrían que quedar 7 sin foto'; end if;
end $$;
commit;
