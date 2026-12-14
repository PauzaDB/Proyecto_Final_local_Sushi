
SET search_path TO public;

select nombre from clientes where comuna is null; --Consulta clientes sin localidad registrada.
select nombre from clientes where email is null; --Consulta los clientes que no registraron su email.
select nombre from productos where categoria is null; --Consulta para identificar productos sin categoria. 
select nombre from productos where precio is null; --Consulta para identificar productos con precio nulo.


--Ranking de platos por categoria, para saber a cual asignar más mercadería para producción y cual reducirle o dar baja de carta.

WITH ventas_producto AS (
    SELECT p.categoria,
           p.nombre,
           SUM(pe.cantidad)                       AS unidades_vendidas,
           SUM(pe.cantidad * COALESCE(pe.precio_unitario, 0))  AS total_ventas 
    FROM productos p
    JOIN pedidos pe ON pe.id_producto = p.id_producto
    GROUP BY p.categoria, p.nombre
),
ranking AS (
    SELECT *,
           RANK() OVER (PARTITION BY categoria ORDER BY unidades_vendidas DESC) AS posicion
    FROM ventas_producto
)
SELECT categoria, posicion, nombre, unidades_vendidas, total_ventas
FROM ranking
WHERE posicion <= 3
ORDER BY categoria, posicion, nombre;


--Top 5 clientes con mayor consumición: Para ofrecerles descuentos especiales o algún beneficio que incentive el consumo.
SELECT c.id_cliente, c.nombre,
       COALESCE(c.comuna, 'Sin comuna')       AS comuna,
       COUNT(pe.id_pedido)                    AS cant_pedidos,
       SUM(pe.cantidad)                       AS unidades,
       SUM(pe.cantidad * pe.precio_unitario)  AS total_consumido
FROM clientes c
JOIN pedidos pe ON pe.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre, c.comuna
ORDER BY total_consumido DESC
LIMIT 5;

--Ventas mensuales, para ubicar los meses con mejor temporada. No se toman en cuenta los pedidos sin fecha. 
SELECT 
    COALESCE(DATE_TRUNC('month', fecha_pedido)::date::text, 'Sin fecha') AS mes,
    COUNT(*) AS cant_pedidos,
    SUM(cantidad) AS unidades,
    SUM(cantidad * precio_unitario) AS total_ventas,
    RANK() OVER (ORDER BY SUM(cantidad * precio_unitario) DESC) AS posicion
FROM pedidos pe
GROUP BY COALESCE(DATE_TRUNC('month', fecha_pedido)::date::text, 'Sin fecha')
ORDER BY total_ventas DESC;

--Aplicaciones de pedidos con más ventas, 
--para verificar en cual es rentable abonar el servicio premium para aumentar el alcance.

SELECT plataforma,
       COUNT(*)                                AS cant_pedidos,
       SUM(cantidad)                           AS unidades,
       SUM(cantidad * precio_unitario)         AS total_ventas,
       ROUND(100.0 * SUM(cantidad * precio_unitario)
             / SUM(SUM(cantidad * precio_unitario)) OVER (), 1) AS pct_del_total
FROM pedidos
GROUP BY plataforma
ORDER BY total_ventas DESC;


