-- 03/12/2026 · Copas de vino Rigolleau (compradas en MegaMix). Pablo tiene las dos: Baires vino 465 ml (05960636) y Cuyo vino
-- 400 ml (05960638). Precio = costo del pedido a MegaMix SIN IVA (Baires $1.647, Cuyo $1.544) + 21 % IVA, × 1,6.
-- Reemplazan a la «Copa vino» genérica (DURA-COPA-VINO, art. 1219 del programa, alta de hoy y sin pedidos).
begin;
insert into catalogo_visual_productos (codigo, nombre, marca, categoria, mayorista, uc, foto, venta, eventual, codigo_proveedor, eans, updated_at)
values
  ('RIGO-COPA-BAIRES-VINO-465', 'Copa Baires vino 465 ml (Rigolleau)', 'Durax', 'Bazar', round(1647 * 1.21 * 1.6, 2), null,
   'catalogo-fotos/rigolleau_copa_baires_vino_465.jpg', '{"pres": [{"id": "un", "sug": [1, 3, 6], "label": "Unidad", "factor": 1}]}'::jsonb, true, '05960636', null, now()),
  ('RIGO-COPA-CUYO-VINO-400',   'Copa Cuyo vino 400 ml (Rigolleau)',   'Durax', 'Bazar', round(1544 * 1.21 * 1.6, 2), null,
   'catalogo-fotos/rigolleau_copa_cuyo_vino_400.jpg',   '{"pres": [{"id": "un", "sug": [1, 3, 6], "label": "Unidad", "factor": 1}]}'::jsonb, true, '05960638', null, now())
on conflict (codigo) do nothing;
delete from catalogo_visual_productos where codigo = 'DURA-COPA-VINO';
do $$ begin
  if (select count(*) from catalogo_visual_productos where marca = 'Durax') <> 30 then raise exception 'Durax tendría que quedar con 30'; end if;
end $$;
commit;
