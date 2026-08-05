# Análisis de Operaciones y Ventas E-commerce (Olist Dataset)

## Contexto del proyecto
Este proyecto simula el entorno de datos de un marketplace real. El objetivo principal fue construir una base de datos relacional robusta desde cero y utilizar análisis de datos para extraer métricas clave sobre logística, comportamiento financiero y rendimiento B2B

## Herramientas y Tecnologías:
* **Motor de Base de Datos:** SQL Server (SSMS)
* **Lenguaje:** T-SQL
* **Técnicas aplicadas:** Modelado Relacional (DDL), Ingesta de Datos (BULK INSERT), Integridad Referencial (Primary/Foreign Keys), Funciones de Ventana, Agregación, Lógica Condicional

## Arquitectura de Datos (Modelo Relacional)
El esquema consta de 9 tablas conectadas, procesando mas de 100.000 pedidos
![alt text](https://github.com/ctcuenca/Olist-Dataset-Analysis/blob/main/Diagrama_De_Base_De_Datos.png)

## Principales Insights y Hallazgos
* **Impacto Logístico en la Satisfacción:** Se demostró que los pedidos que superan la fecha estimada de entrega sufren una caída drástica en el puntaje promedio de las reseñas otorgadas por los usuarios
* **Costos de Flete vs Producto:** Se detectaron categorías de productos especificas donde el costo de envío representa un porcentaje desproporcionado respecto al precio del articulo, señalando una oportunidad de optimización logística
* **Comportamiento financiero:** El análisis de los métodos de pago reveló las preferencias de los usuarios respecto a la cantidad de cuotas y el volumen de recaudación por cada pasarela
* **Rendimiento B2B:** Se aisló el Top 10 de vendedores con mayor volumen de facturación en pedidos completados exitosamente, identificando nodos críticos para la salud comercial de la plataforma
