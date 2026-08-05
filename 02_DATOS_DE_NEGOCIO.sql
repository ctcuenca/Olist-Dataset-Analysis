USE Olist_Ecommerce
GO
-- CALIFICACIONES ANTE ENTREGAS A TIEMPO Y RETRASOS
SELECT
	CASE
		WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Llegó tarde'
		ELSE 'Llegó a tiempo'
	END AS estado_entrega,
	COUNT(o.order_id) AS total_pedidos,
	ROUND(AVG(CAST(r.review_score AS FLOAT)), 2) AS puntaje_promedio_reseñas
FROM orders o
INNER JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
	AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 
	CASE
		WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Llegó tarde'
		ELSE 'Llegó a tiempo'
	END;

--COSTOS DE ENVIO SIMILARES AL COSTO DE PRODUCTO
USE Olist_Ecommerce
GO
SELECT TOP 15
	t.product_category_name_english AS categoria,
	ROUND(AVG(i.price), 2) AS precio_promedio_producto,
	ROUND(AVG(i.freight_value), 2) AS costo_envio_promedio,
	ROUND((AVG(i.freight_value) / AVG(i.price))*100, 2) AS porcentaje_costo_envio
from items i
INNER JOIN products p ON i.product_id = p.product_id
INNER JOIN translations t ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
HAVING COUNT(i.order_id) > 50
ORDER BY porcentaje_costo_envio DESC;
--VENDEDORES IMPORTANTES
USE Olist_Ecommerce
GO
SELECT TOP 10
	s.seller_id,
	s.seller_city AS ciudad_vendedor,
	COUNT(i.order_item_id) AS cantidad_articulos_vendidos,
	SUM(i.price) AS facturacion_total
FROM sellers s
INNER JOIN items i ON s.seller_id = i.seller_id
INNER JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id, s.seller_city
ORDER BY facturacion_total DESC
--TOP 10 MAS VENDIDOS
USE Olist_Ecommerce
GO
SELECT TOP 10
	t.product_category_name_english AS Categoria,
	COUNT(i.product_id) AS Cantidad_Vendida
FROM items i
JOIN products p ON i.product_id = p.product_id
JOIN translations t ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY Cantidad_Vendida DESC;