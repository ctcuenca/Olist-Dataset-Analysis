USE Olist_Ecommerce
GO
-- CALCULO TIEMPO PROMEDIO DE ENTREGA DE PEDIDOS EXITOSOS
SELECT
	AVG(DATEDIFF(DAY,order_purchase_timestamp, order_delivered_customer_date)) AS tiempo_promedio_entrega_dias,
	MIN(DATEDIFF(DAY,order_purchase_timestamp, order_delivered_customer_date)) AS entrega_mas_rapida,
	MAX(DATEDIFF(DAY,order_purchase_timestamp, order_delivered_customer_date)) AS entrega_mas_lenta
FROM [ORDERS]
WHERE order_status = 'delivered'
	and order_delivered_customer_date IS NOT NULL;
--TIPOS DE PAGO, TRANSACCIONES, TOTALES
USE Olist_Ecommerce
GO
SELECT 
	payment_type AS metodo_pago,
	COUNT(order_id) AS cantidad_transacciones,
	ROUND(AVG(CAST(payment_installments AS FLOAT)),1) AS promedio_cuotas,
	SUM(payment_value) AS total_recaudado
FROM payments
WHERE payment_type <> 'not defined'
GROUP BY payment_type
ORDER BY total_recaudado DESC
--CLIENTES FRECUENTES
USE Olist_Ecommerce
GO
SELECT 
	c.customer_unique_id,
	COUNT(o.order_id) AS cantidad_compras,
	SUM(p.payment_value) AS total_gastado_historico
FROM customer c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p on o.order_id = p.order_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1
ORDER BY cantidad_compras DESC;
--DIAS Y HORARIOS PICO
USE Olist_Ecommerce
GO
SELECT
	DATENAME(WEEKDAY, order_purchase_timestamp) AS dia_semana,
	DATEPART(HOUR, order_purchase_timestamp) AS hora_dia,
	COUNT(order_id) AS total_pedidos
FROM orders
WHERE order_status = 'delivered'
GROUP BY 
	DATENAME(WEEKDAY, order_purchase_timestamp),
	DATEPART(HOUR, order_purchase_timestamp)
ORDER BY total_pedidos DESC