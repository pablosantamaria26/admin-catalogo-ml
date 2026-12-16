-- 16/12/2026 · Copa Milkshake Vicenza 340 ml (Rigolleau), suelta y set x6. Van bajo la marca Durax, como el resto del vidrio.
-- Precios del flyer que mandó Pablo (equivalen a costo MegaMix + 21 % IVA x 1,45; MegaMix: $1.750 y $11.329 sin IVA).
begin;
insert into catalogo_visual_productos (codigo, nombre, marca, categoria, mayorista, uc, foto, venta, eventual, codigo_proveedor, eans, updated_at)
values
  ('RIGO-COPA-MILKSHAKE-VICENZA-340', 'Copa Milkshake Vicenza 340 ml (Rigolleau)', 'Durax', 'Bazar', 3070, null,
   'catalogo-fotos/rigolleau_copa_milkshake_vicenza_340.jpg', '{"pres": [{"id": "un", "sug": [1, 3, 6], "label": "Unidad", "factor": 1}]}'::jsonb, true, '05960640', null, now()),
  ('RIGO-COPA-MILKSHAKE-VICENZA-SET-X6', 'Set x6 Copa Milkshake Vicenza 340 ml (Rigolleau)', 'Durax', 'Bazar', 19876, null,
   'catalogo-fotos/rigolleau_copa_milkshake_vicenza_set_x6.jpg', '{"pres": [{"id": "un", "sug": [1, 3, 6], "label": "Set x6", "factor": 1}]}'::jsonb, true, '05960656', null, now())
on conflict (codigo) do nothing;
do $$ begin
  if (select count(*) from catalogo_visual_productos where codigo like 'RIGO-COPA-MILKSHAKE-VICENZA-%' and mayorista in (3070, 19876)) <> 2 then raise exception 'tendrían que quedar las 2 copas'; end if;
end $$;
commit;
