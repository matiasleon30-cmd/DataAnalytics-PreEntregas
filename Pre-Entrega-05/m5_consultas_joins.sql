-- ===================================
-- PRE-ENTREGA 5: CONSULTAS COCN JOINS
-- MOTOR: SQL SERVER
-- ===================================
USE Ventas_Tech_DB;

SELECT * FROM categorias;
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;

-- =================================================
-- Consulta 1 - Vista base del proyecto (INNER JOIN)
-- Proposito: Combinar la tabla de ventas con las
-- tablas descriptivas 
-- =================================================
SELECT
	v.id_venta,
	v.fecha_venta,
	c.id_cliente,
	c.nombre AS nombre_cliente,
	c.ciudad,
	p.id_producto,
	cat.nombre_categoria AS categoria,
	v.cantidad,
	v.precio_unitario,
	v.cantidad * v.precio_unitario AS total_venta
FROM ventas as v
INNER JOIN clientes AS c
	ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
	ON v.id_producto = p.id_producto
INNER JOIN categorias as cat
	ON p.id_categoria = cat.id_categoria;

-- Hallazgo: Computacion concentra la mayor facturacion total, siendo la principal
-- fuente de ingresos durante el periodo de Marzo

-- ===================================================
-- Consulta 2 - Clientes sin ventas (LEFT JOIN)
-- Proposito: Identificar clientes registrados que aun
-- no realizaron ninguna compra.
-- ===================================================
SELECT
	c.nombre AS nombre_cliente,
	c.email,
	c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
	ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: No se encontraron clientes sin ventas

-- ===================================================
-- Consulta 3 - Productos sin ventas (LEFT JOIN)
-- Proposito: Identificar productos del catalogo que 
-- no tienen ninguna venta registrada
-- ===================================================
SELECT
	p.nombre_producto,
	cat.nombre_categoria AS categoria,
	p.precio
FROM productos AS p
INNER JOIN categorias AS cat
	ON p.id_producto = cat.id_categoria
LEFT JOIN ventas AS v
	ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

-- Hallazgo: No se encontraron productos sin ventas

-- ===================================================
-- Consulta 4 - Consolidado por canal (UNION ALL)
-- Proposito: Comparar la facturacion de dos periodos
-- de marzo de 2024.
-- ===================================================
SELECT 
	canal, 
	SUM(total) AS total_canal
FROM (
    SELECT 
		fecha_venta, 
		cantidad * precio_unitario AS total, 
		'Periodo 1' AS canal
    FROM ventas
	WHERE fecha_venta >= '2024-03-01'
		AND fecha_venta < '2024-03-11'

    UNION ALL

    SELECT 
		fecha_venta, 
		cantidad * precio_unitario AS total, 
		'Periodo 2' AS canal
    FROM ventas 
	WHERE fecha_venta >= '2024-03-11'
		AND fecha_venta < '2024-04-01'
) AS consolidado
GROUP BY canal;

-- Hallazgo: El periodo 1 concentra la maor factuacion total
-- Ambos registraron 5 periodos, pero el primero genero mayores ingresos 