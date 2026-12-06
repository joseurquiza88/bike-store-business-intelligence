# Medidas DAX \| Bike Store

Documentación de las medidas DAX desarrolladas para el proyecto **Bike
Store -- Análisis de ventas y desempeño comercial**.

Las medidas se organizaron por área de análisis para facilitar su
consulta y mantenimiento. Para cada una se incluye el nombre, la
expresión DAX y la pregunta de negocio que permite responder.

> **Nota:** Las expresiones utilizan los nombres de tablas y columnas
> del modelo de Power BI del proyecto. Se mantienen los nombres
> originales de las medidas y los campos.

## Índice

1.  [Ventas e ingresos](#1-ventas-e-ingresos)
2.  [Análisis temporal](#2-análisis-temporal)
3.  [Participación y distribución](#3-participación-y-distribución)
4.  [Pedidos y envíos](#4-pedidos-y-envíos)
5.  [Clientes y vendedores](#5-clientes-y-vendedores)
6.  [Inventario](#6-inventario)

------------------------------------------------------------------------

## 1. Ventas e ingresos

### Ingresos

**Pregunta de negocio:** ¿Cuánto dinero generaron las ventas concretadas
durante el período?

``` dax
Ingresos =
CALCULATE(
    SUM(Ventas[Ingreso Línea]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Ingresos Brutos

**Pregunta de negocio:** ¿Cuál fue el importe total de las ventas antes
de aplicar los descuentos?

``` dax
Ingresos Brutos =
CALCULATE(
    SUM(Ventas[Monto Bruto]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Ingresos Todos Los Estados

**Pregunta de negocio:** ¿Cuál es el importe total registrado en ventas,
independientemente del estado de los pedidos?

``` dax
Ingresos Todos Los Estados =
SUM(Ventas[Ingreso Línea])
```

### Monto Descontado

**Pregunta de negocio:** ¿Cuánto dinero se descontó sobre el importe
bruto de las ventas?

``` dax
Monto Descontado =
[Ingresos Brutos] - [Ingresos]
```

### Descuento %

**Pregunta de negocio:** ¿Qué porcentaje del importe bruto de las ventas
representaron los descuentos?

``` dax
Descuento % =
DIVIDE(
    [Monto Descontado],
    [Ingresos Brutos]
)
```

### Ticket Promedio

**Pregunta de negocio:** ¿Cuál fue el importe promedio por pedido
completado?

``` dax
Ticket Promedio =
DIVIDE(
    [Ingresos],
    [Pedidos]
)
```

### Unidades Vendidas

**Pregunta de negocio:** ¿Cuántas unidades de productos se vendieron en
pedidos completados?

``` dax
Unidades Vendidas =
CALCULATE(
    SUM(Ventas[quantity]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Pedidos

**Pregunta de negocio:** ¿Cuántos pedidos se concretaron durante el
período?

``` dax
Pedidos =
CALCULATE(
    DISTINCTCOUNT(Ventas[order_id]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Pedidos Totales

**Pregunta de negocio:** ¿Cuántos pedidos se registraron,
independientemente de su estado?

``` dax
Pedidos Totales =
DISTINCTCOUNT(Ventas[order_id])
```

------------------------------------------------------------------------

## 2. Análisis temporal

### Ingresos Año Anterior

**Pregunta de negocio:** ¿Cuánto dinero se generó en el mismo período
del año anterior?

``` dax
Ingresos Año Anterior =
CALCULATE(
    [Ingresos],
    SAMEPERIODLASTYEAR(DimCalendario[Date])
)
```

### Variación % YoY

**Pregunta de negocio:** ¿Qué variación porcentual tuvieron los ingresos
respecto al mismo período del año anterior?

``` dax
Variación % YoY =
DIVIDE(
    [Ingresos] - [Ingresos Año Anterior],
    [Ingresos Año Anterior]
)
```

### Ingresos Acumulados YTD

**Pregunta de negocio:** ¿Cuánto dinero se acumuló en ingresos desde el
inicio del año hasta la fecha seleccionada?

``` dax
Ingresos Acumulados YTD =
TOTALYTD(
    [Ingresos],
    DimCalendario[Date]
)
```

------------------------------------------------------------------------

## 3. Participación y distribución

### % del Total Tiendas

**Pregunta de negocio:** ¿Qué participación tienen los ingresos de cada
tienda sobre el total de ingresos de las tiendas seleccionadas?

``` dax
% del Total Tiendas =
DIVIDE(
    [Ingresos],
    CALCULATE(
        [Ingresos],
        ALLSELECTED(DimTienda)
    )
)
```

### % del Total Categorías

**Pregunta de negocio:** ¿Qué participación tienen los ingresos de cada
categoría sobre el total de ingresos de las categorías seleccionadas?

``` dax
% del Total Categorías =
DIVIDE(
    [Ingresos],
    CALCULATE(
        [Ingresos],
        ALLSELECTED(DimProducto[category_name])
    )
)
```

------------------------------------------------------------------------

## 4. Pedidos y envíos

### % Entregas Tardías

**Pregunta de negocio:** ¿Qué porcentaje de los pedidos completados tuvo
una entrega tardía?

``` dax
% Entregas Tardías =
DIVIDE(
    CALCULATE(
        DISTINCTCOUNT(Ventas[order_id]),
        Ventas[Entrega Tardía] = 1,
        Ventas[Estado Pedido] = "Completado"
    ),
    [Pedidos]
)
```

### % Pedidos Completados

**Pregunta de negocio:** ¿Qué porcentaje del total de pedidos
registrados corresponde a pedidos completados?

``` dax
% Pedidos Completados =
DIVIDE(
    [Pedidos],
    [Pedidos Totales]
)
```

### % Pedidos Rechazados

**Pregunta de negocio:** ¿Qué porcentaje del total de pedidos
registrados corresponde a pedidos rechazados?

``` dax
% Pedidos Rechazados =
DIVIDE(
    CALCULATE(
        [Pedidos Totales],
        Ventas[Estado Pedido] = "Rechazado"
    ),
    [Pedidos Totales]
)
```

### Días de Envío Prom

**Pregunta de negocio:** ¿Cuántos días transcurren en promedio para el
envío de los pedidos completados?

``` dax
Días de Envío Prom =
CALCULATE(
    AVERAGE(Ventas[Días de Envío]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Pedidos Abiertos

**Pregunta de negocio:** ¿Cuántos pedidos permanecen pendientes o en
proceso?

``` dax
Pedidos Abiertos =
CALCULATE(
    [Pedidos Totales],
    Ventas[Estado Pedido] IN {
        "Pendiente",
        "En proceso"
    }
)
```

------------------------------------------------------------------------

## 5. Clientes y vendedores

### Clientes Únicos

**Pregunta de negocio:** ¿Cuántos clientes realizaron compras
completadas?

``` dax
Clientes Únicos =
CALCULATE(
    DISTINCTCOUNT(Ventas[customer_id]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Unidades por Pedido

**Pregunta de negocio:** ¿Cuántas unidades se venden, en promedio, por
cada pedido completado?

``` dax
Unidades por Pedido =
DIVIDE(
    [Unidades Vendidas],
    [Pedidos]
)
```

### Ranking Vendedor

**Pregunta de negocio:** ¿Cuál es la posición de cada vendedor según los
ingresos generados?

``` dax
Ranking Vendedor =
RANKX(
    ALLSELECTED(DimVendedor[Nombre Completo]),
    [Ingresos]
)
```

### Ingreso por Cliente

**Pregunta de negocio:** ¿Cuánto dinero generan, en promedio, los
clientes que realizaron compras completadas?

``` dax
Ingreso por Cliente =
DIVIDE(
    [Ingresos],
    [Clientes Únicos]
)
```

### Vendedores Activos

**Pregunta de negocio:** ¿Cuántos vendedores registraron ventas
correspondientes a pedidos completados?

``` dax
Vendedores Activos =
CALCULATE(
    DISTINCTCOUNT(Ventas[staff_id]),
    Ventas[Estado Pedido] = "Completado"
)
```

### Ingreso por Vendedor

**Pregunta de negocio:** ¿Cuántos ingresos genera, en promedio, cada
vendedor activo?

``` dax
Ingreso por Vendedor =
DIVIDE(
    [Ingresos],
    [Vendedores Activos]
)
```

### Pedidos por Vendedor

**Pregunta de negocio:** ¿Cuántos pedidos completados gestiona, en
promedio, cada vendedor activo?

``` dax
Pedidos por Vendedor =
DIVIDE(
    [Pedidos],
    [Vendedores Activos]
)
```

------------------------------------------------------------------------

## 6. Inventario

### Stock Total

**Pregunta de negocio:** ¿Cuántas unidades hay disponibles en inventario
considerando todas las tiendas y productos?

``` dax
Stock Total =
SUM(Inventario[quantity])
```

------------------------------------------------------------------------

## Consideraciones

-   Las medidas **Ingresos**, **Ingresos Brutos**, **Pedidos**,
    **Unidades Vendidas** y **Clientes Únicos** consideran únicamente
    pedidos con estado **Completado**.
-   **Pedidos Totales** e **Ingresos Todos Los Estados** incluyen todos
    los estados de pedido.
-   Las medidas de participación utilizan `ALLSELECTED` para calcular
    los porcentajes sobre los elementos seleccionados en el contexto de
    los filtros.
-   Las medidas de variación interanual y acumulación anual utilizan la
    tabla `DimCalendario`.
-   Las medidas que utilizan `DIVIDE` contemplan divisores iguales a
    cero o valores en blanco según el comportamiento predeterminado de
    la función.

Este documento describe las medidas incluidas en el proyecto y las
preguntas de negocio que buscan responder.
