-- 17/12/2026 · Copa Milkshake Vicenza: Pablo pide pasar de los precios del flyer (×1,45) a la regla de siempre, costo con IVA × 1,6.
-- Costos con IVA que pasó Pablo: suelta $2.117,50 · set x6 $13.708,09 (MegaMix $1.750 y $11.329 sin IVA + 21 %).
begin;
update catalogo_visual_productos c set mayorista = round(v.costo * 1.6, 2), updated_at = now()
from (values ('RIGO-COPA-MILKSHAKE-VICENZA-340', 2117.50::numeric), ('RIGO-COPA-MILKSHAKE-VICENZA-SET-X6', 13708.09)) v(codigo, costo)
where c.codigo = v.codigo;
do $$ begin
  if (select count(*) from catalogo_visual_productos where (codigo, mayorista) in (('RIGO-COPA-MILKSHAKE-VICENZA-340', 3388.00), ('RIGO-COPA-MILKSHAKE-VICENZA-SET-X6', 21932.94))) <> 2 then raise exception 'los precios no quedaron'; end if;
end $$;
commit;
