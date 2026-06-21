-- Q1: Lista todos los productos únicos disponibles
SELECT DISTINCT producto AS producto_disponible
FROM ventas
WHERE producto IS NOT NULL 
  AND producto != '';


-- Q2: Pedidos del primer trimestre con cantidad mayor a 5
SELECT *
FROM ventas
WHERE fecha BETWEEN '2024-01-01' AND '2024-03-31'
  AND cantidad > 5;


-- Q3: Vendedores cuyo ingreso bruto total supera $10,000 USD
SELECT 
    vendedor,
    SUM(cantidad * precio_unitario) AS ingreso_bruto_total
FROM ventas
WHERE cantidad > 0
GROUP BY vendedor
HAVING ingreso_bruto_total > 10000;


-- Q4: Resumen por categoría
SELECT 
    categoria,
    COUNT(order_id) AS total_pedidos,
    SUM(cantidad) AS unidades_vendidas,
    AVG(precio_unitario) AS precio_unitario_promedio
FROM ventas
WHERE cantidad > 0
GROUP BY categoria;


-- Q5: Cumplimiento de meta por vendedor usando JOIN
SELECT 
    v.vendedor,
    ven.zona,
    ven.meta_mensual,
    SUM(v.cantidad * v.precio_unitario) AS ingreso_bruto_total,
    ROUND((SUM(v.cantidad * v.precio_unitario) / ven.meta_mensual) * 100, 2) AS porcentaje_cumplimiento
FROM ventas v
JOIN vendedores ven
    ON v.vendedor = ven.vendedor
WHERE v.cantidad > 0
GROUP BY v.vendedor, ven.zona, ven.meta_mensual;


-- Q6: Cliente que generó el mayor ingreso total en el primer semestre
SELECT 
    cliente_id,
    ingreso_total
FROM (
    SELECT 
        cliente_id,
        SUM(cantidad * precio_unitario) AS ingreso_total
    FROM ventas
    WHERE cantidad > 0
      AND fecha BETWEEN '2024-01-01' AND '2024-06-30'
    GROUP BY cliente_id
) AS resumen_clientes
ORDER BY ingreso_total DESC
LIMIT 1;