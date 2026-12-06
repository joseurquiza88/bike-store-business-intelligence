
# Bike Store | Análisis de ventas y desempeño comercial

**Business Intelligence | Análisis de Datos | Power BI**

Proyecto de análisis de datos orientado a evaluar el desempeño comercial y operativo de una cadena de tiendas de bicicletas en Estados Unidos. A través de la integración, transformación y análisis de datos, se desarrolló un dashboard interactivo en Power BI para identificar tendencias, evaluar indicadores de negocio y detectar oportunidades de mejora.

El proyecto fue desarrollado en equipo como parte del **Grupo de Trabajo de Data Analytics de Blur Consulting**.

---

## 1. Contexto del proyecto

El proyecto se desarrolla sobre una cadena comercializadora de bicicletas que opera en Estados Unidos y cuenta con tres tiendas físicas.

La empresa dispone de información relacionada con sus ventas, productos, clientes, tiendas, vendedores, pedidos e inventario. Sin embargo, para realizar un seguimiento integral de su desempeño comercial, resulta necesario consolidar y analizar estos datos desde distintas perspectivas.

El análisis comprende el período **2016–2018** y busca proporcionar una visión general del negocio, identificar los principales factores que impulsan los ingresos y detectar posibles problemas u oportunidades de mejora en la gestión comercial y operativa.

#### Problemática del negocio

La empresa necesita mejorar el seguimiento de su desempeño comercial y contar con información integrada que permita:

- Analizar la evolución de los ingresos y las ventas.
- Comparar el rendimiento de las distintas tiendas y vendedores.
- Identificar las marcas, categorías y productos con mayor participación en los ingresos.
- Evaluar el comportamiento de los descuentos y su relación con las ventas.
- Monitorear la gestión de pedidos y el cumplimiento de las entregas.
- Comprender la contribución de los clientes.
- Analizar la disponibilidad y distribución del inventario.

La falta de una visión consolidada de estos indicadores dificulta la identificación de diferencias de rendimiento y la detección de oportunidades de mejora.

## 2. Objetivos

### Objetivo general

Desarrollar un dashboard interactivo en Power BI que permita analizar el desempeño comercial de la empresa, identificar tendencias y oportunidades de mejora, y proporcionar información relevante para respaldar la toma de decisiones.

### Objetivos específicos

- Analizar la evolución temporal de los ingresos y el volumen de pedidos.
- Comparar el desempeño comercial de las tiendas y los vendedores.
- Identificar las marcas, categorías y productos que generan mayores ingresos.
- Evaluar el comportamiento de los descuentos y su relación con los ingresos y las unidades vendidas.
- Analizar la contribución de los clientes al negocio.
- Monitorear el estado de los pedidos, los tiempos de envío y las entregas fuera de plazo.
- Evaluar la disponibilidad y distribución del inventario entre las tiendas.
- Elaborar hallazgos y recomendaciones que contribuyan a mejorar la gestión comercial y operativa.

### Usuarios del dashboard

El análisis está orientado principalmente a:

- **Gerencia Comercial:** seguimiento del desempeño general del negocio e identificación de tendencias.
- **Responsables de tiendas:** evaluación del rendimiento de cada sucursal, vendedores, productos e indicadores operativos.

## 3. Preguntas de negocio

Para orientar el análisis y definir los indicadores del dashboard, se plantearon seis áreas de investigación:

| Área de análisis | Preguntas de negocio |
|---|---|
| Evolución de ingresos | ¿Cómo evolucionan los ingresos a lo largo del tiempo? ¿Existe un crecimiento interanual? ¿Se identifican patrones estacionales? |
| Tiendas y vendedores | ¿Qué tiendas generan mayores ingresos? ¿Existen diferencias significativas en el desempeño de los vendedores? |
| Productos y marcas | ¿Qué categorías y marcas generan mayores ingresos? ¿Qué productos tienen mejor desempeño comercial? |
| Descuentos | ¿Qué participación tienen los descuentos en las ventas? ¿Los mayores descuentos se relacionan con un mayor volumen de unidades vendidas? |
| Pedidos y envíos | ¿Qué proporción de pedidos se completa, rechaza o permanece pendiente? ¿Qué porcentaje de pedidos completados presenta retrasos en los envíos? |
| Clientes | ¿Cómo se distribuyen los ingresos entre los clientes? ¿Qué regiones concentran mayores ingresos? ¿Cuál es el valor promedio de compra? |

Estas preguntas guiaron el proceso de análisis, la selección de indicadores, el desarrollo de medidas DAX y el diseño de las visualizaciones.

## 4. Fuente de datos

Se utilizó el dataset **Bike Store Relational Database**, disponible en Kaggle.

**Fuente:** [Bike Store Relational Database – Kaggle](https://www.kaggle.com/datasets/dillonmyrick/bike-store-sample-database)


## 5. Proceso de trabajo

El desarrollo del proyecto comprendió distintas etapas, desde la exploración de los datos hasta la elaboración de hallazgos y recomendaciones.

-  Exploración y comprensión de los datos: Se realizó una revisión inicial de los nueve archivos para comprender su estructura y contenido.
-  Limpieza y transformación: Se utilizó Power Query para preparar los datos antes de incorporarlos al modelo.
-  Validación de integridad referencial: Se realizaron validaciones mediante **Left Anti Join** en Power Query para identificar registros sin correspondencia entre tablas relacionadas.
-  Modelado de datos: Se diseñó un modelo dimensional basado en un **Esquema en Estrella (Star Schema)**. Se organizó en dos tablas de hechos y cinco dimensiones.
-  Desarrollo de medidas DAX: Se desarrollaron 27 medidas DAX para calcular indicadores y responder las preguntas de negocio.

## 6. Dashboard desarrollado: 

Se desarrolló un dashboard interactivo en Power BI compuesto por seis páginas, cada una orientada a una dimensión específica del desempeño comercial y operativo.
[Ver dashboard de Power BI](Dashboard/Bike_Store.pbix)

## 7. Principales hallazgos

A partir del análisis se identificaron los siguientes resultados relevantes:

#### Evolución de los ingresos:

- Los ingresos totales alcanzaron aproximadamente **USD 6,66 millones** durante el período analizado.
- En 2017 se registró un crecimiento aproximado del **41% respecto de 2016**.
- Durante el primer trimestre de 2018, los ingresos presentaron un crecimiento interanual del 7,7%.

#### Desempeño de las tiendas

- **Baldwin Bikes concentró aproximadamente el 70% de los ingresos totales**, con una participación significativamente superior a la de las otras dos tiendas.
- Rowlett Bikes y Santa Cruz Bikes presentaron una contribución considerablemente menor.
Este resultado evidencia diferencias importantes en el desempeño comercial entre las sucursales.

#### Productos y marcas

- Mountain Bikes fue la categoría con mayores ingresos, alcanzando aproximadamente USD 2,49 millones.
- Trek se destacó como una de las marcas con mayor participación.
- Trek Slash 2016 fue el producto con mayores ingresos.
- Se registraron ventas para 278 productos, mientras que 43 productos no presentaron ventas durante el período.

#### Descuentos

- El rango de descuento del 20% concentró el mayor importe total de descuentos, aproximadamente **USD 341.790**.
- Sin embargo, las unidades vendidas fueron relativamente similares entre los distintos rangos de descuento.

Este comportamiento plantea la necesidad de evaluar si los descuentos más elevados generan un incremento suficiente en el volumen de ventas como para justificar su impacto sobre los ingresos y la rentabilidad.

#### Clientes

- Nueva York concentró aproximadamente el **70% de los ingresos**, equivalente a USD 4,70 millones.
- California ocupó el segundo lugar, con aproximadamente USD 1,26 millones.
- Texas registró alrededor de USD 0,71 millones.

Se observa una concentración geográfica importante de los ingresos en el estado de Nueva York.

#### Pedidos y envíos

- Aproximadamente el **89,5% de los pedidos registrados fueron completados**.
- Se identificaron 125 pedidos que permanecían abiertos.
- El **31,7% de los pedidos completados presentó retrasos en los envíos**.
- Santa Cruz Bikes registró el mayor porcentaje de entregas tardías, con un 36,6%, seguida por Baldwin Bikes con un 31,1% y Rowlett Bikes con un 16%.
- El tiempo promedio de envío fue de aproximadamente dos días.

Aunque los tiempos promedio de envío fueron similares, los porcentajes de entregas tardías mostraron diferencias entre las tiendas.

#### Inventario

- Se identificaron aproximadamente 14.000 unidades disponibles en stock.
- El valor estimado del inventario alcanzó USD 19,82 millones.
- Se encontraron 25 productos sin disponibilidad de stock.
- Se observaron diferencias entre las cantidades disponibles y las unidades vendidas de determinadas categorías.


## 8. Recomendaciones de negocio

A partir de los hallazgos, se proponen las siguientes líneas de acción para la gestión comercial y operativa.

#### 1. Analizar las diferencias de desempeño entre tiendas

Investigar los factores que explican la mayor participación de Baldwin Bikes en los ingresos, comparando su desempeño con el de Rowlett y Santa Cruz.

Se recomienda profundizar en variables como la composición de productos vendidos, el comportamiento de los clientes y el rendimiento de los vendedores para identificar prácticas que puedan replicarse en otras sucursales.

#### 2. Evaluar la efectividad de las políticas de descuentos

Analizar la relación entre los niveles de descuento, las unidades vendidas y los ingresos generados.

Se recomienda incorporar información de costos y márgenes por producto para determinar si los descuentos contribuyen efectivamente a mejorar los resultados comerciales o si reducen la rentabilidad sin generar un incremento significativo en las ventas.

#### 3. Profundizar el análisis del comportamiento de los clientes

Investigar la concentración geográfica de los ingresos y la contribución de los principales clientes.

Se propone analizar la frecuencia de compra, la recurrencia y el valor generado por cada cliente para identificar oportunidades de fidelización y desarrollar acciones comerciales orientadas a fortalecer la relación con los clientes actuales.

#### 4. Mejorar el seguimiento de los pedidos y las entregas

Profundizar el análisis de las causas de los retrasos, especialmente en Santa Cruz Bikes, que presenta el mayor porcentaje de entregas tardías.

Se recomienda monitorear los pedidos pendientes y establecer indicadores de seguimiento que permitan detectar demoras y mejorar el cumplimiento de las fechas de entrega.

#### 5. Optimizar la gestión del inventario

Comparar la disponibilidad de stock con el comportamiento de las ventas para identificar productos con posibles faltantes y diferencias en la distribución entre tiendas.

Se recomienda incorporar información histórica de inventario para analizar su evolución y mejorar la planificación de compras y reposición.

#### 6. Mantener y ampliar el sistema de seguimiento

Mantener actualizado el dashboard e incorporar nuevos períodos de información para facilitar el monitoreo continuo de los indicadores.

También se propone ampliar el análisis con información adicional sobre costos, márgenes y evolución histórica del inventario, de manera que las decisiones puedan apoyarse en una visión más completa del negocio.


## 9. Estructura del repositorio

El repositorio está organizado de la siguiente manera:

```text
bike-store-business-intelligence/
│
├── Data/
│   ├── brands.csv
│   ├── categories.csv
│   ├── customers.csv
│   ├── order_items.csv
│   ├── orders.csv
│   ├── products.csv
│   ├── staffs.csv
│   ├── stocks.csv
│   └── stores.csv
│
├── Dashboard/
│   └── [BikeStores.pbip]
│
├── img/
│   ├── Resumen Ejecutivo png
│   ├── Inventario.png
│   ├── PedidosyEnvios.png
│   ├── ProductosyCategorias
│   ├── Clientes png
│   └── TiendasyVendedores
│
├── informe/
│   ├── Proyecto_BikeStores.pptx
│   └── Informe-Final.pdf
│
├── Documentacion/
│   ├── Diccionario_de_Datos.md
│   ├── Fuente.md
│   └── Medidas_DAX.md
│
├── README.md
└── .gitignore
```


## 10. Equipo de trabajo

Proyecto desarrollado en equipo como parte del **Grupo de Trabajo de Data Analytics de Blur Consulting**.

- Jhan Franco
- Marcia Coceres
- Marcelo Morales
- Josefina Urquiza

---

**Categorías:** Data Analytics · Business Intelligence · Power BI · Data Modeling · DAX · Data Visualization
