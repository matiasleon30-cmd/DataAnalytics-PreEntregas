-- ===========================================
-- PRE ENTREGA 4: CONSULTAS SQL DE NEGOCIO
-- AUTOR: Matias Ariel Leon
-- MOTOR: SQL Server
-- ============================================
USE Ventas_Tech_DB;

SELECT * FROM ventas;

-- == CONSULTA 1 : Resumen ejecutivo mensual  == --
SELECT
	MONTH(fecha_venta) AS mes,
	SUM(cantidad * precio_unitario) AS total_facturado,
	COUNT(*) as cantidad_pedidos,
	AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- == CONSULTA 2 : Ranking de productos == --
SELECT TOP 5
	id_producto,
	SUM(cantidad) AS unidades_vendidas,
	SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- == CONSULTA 3 : Clientes Recurrentes == --
SELECT
	id_cliente,
	COUNT(*) AS cantidad_pedidos,
	SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- == CONSULTA 4 : Productos por encima o por debajo del promedio == --
WITH facturacion_productos AS(
	SELECT
		id_producto,
		SUM(cantidad * precio_unitario) AS total_facturado
	FROM ventas
	GROUP BY id_producto
)
SELECT 
	id_producto,
	total_facturado,
	CASE
		WHEN total_facturado > (
			SELECT AVG(total_facturado)
			FROM facturacion_productos
		)THEN 'Por encima'
		ELSE 'Por debajo'
	END AS clasificacion
FROM facturacion_productos;

-- =====================================
-- ======== HALLAZGOS CONCRETOS ========
-- 1ero:
-- Los productos 1 y 3 son los principales generadores
-- de ingreso durante Marzo de 2024

-- 2do:
-- Si bien el 2 fue el que unidades vendio durante el mes,
-- el producto 1 genera mayores ingreso

-- 3er:
-- Todos los cliente realizaron 2 pedidos, pero los clientes 1 y 5
-- son los que mayor ingreso tuvieron durante el mes de Marzo
