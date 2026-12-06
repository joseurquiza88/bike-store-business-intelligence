# Diccionario de datos \| Bike Store

Este documento describe la estructura del conjunto de datos utilizado en
el proyecto **Bike Store -- Análisis de ventas y desempeño comercial**.

Se documentan las tablas originales, la cantidad de variables y
registros de cada una, el nombre de sus campos, sus tipos de datos y la
descripción de su contenido.

## 1. Descripción general del dataset

El proyecto utiliza el conjunto de datos **Bike Store Relational
Database**, publicado en Kaggle.

**Fuente:** [Bike Store Relational Database --
Kaggle](https://www.kaggle.com/datasets/dillonmyrick/bike-store-sample-database)

El dataset está compuesto por nueve tablas en formato CSV, que contienen
información sobre marcas, categorías, clientes, productos, pedidos,
detalle de pedidos, empleados, existencias e información de las tiendas.

### Resumen de tablas

  Tabla           Cantidad de variables   Cantidad de filas
  ------------- ----------------------- -------------------
  Brands                              2                   9
  Categories                          2                   7
  Customers                           9               1.445
  Order_items                         6               4.722
  Orders                              8               1.615
  Products                            6                 321
  Staffs                              8                  10
  Stocks                              3                 939
  Stores                              8                   3
  **Total**                      **52**           **9.071**

> Las cantidades corresponden a los valores informados para las tablas
> del dataset utilizado en el proyecto.

## 2. Diccionario de variables

### 2.1. Brands

**Descripción:** contiene la información de las marcas asociadas a los
productos.

-   **Cantidad de variables:** 2
-   **Cantidad de filas:** 9

  Variable       Tipo de dato   Descripción
  -------------- -------------- ----------------------------------
  `brand_id`     Texto          Identificador único de la marca.
  `brand_name`   Texto          Nombre de la marca.

### 2.2. Categories

**Descripción:** contiene las categorías en las que se clasifican los
productos.

-   **Cantidad de variables:** 2
-   **Cantidad de filas:** 7

  Variable          Tipo de dato   Descripción
  ----------------- -------------- --------------------------------------
  `category_id`     Texto          Identificador único de la categoría.
  `category_name`   Texto          Nombre de la categoría del producto.

### 2.3. Customers

**Descripción:** contiene los datos de identificación, contacto y
ubicación de los clientes.

-   **Cantidad de variables:** 9
-   **Cantidad de filas:** 1.445

  Variable        Tipo de dato   Descripción
  --------------- -------------- ----------------------------------
  `customer_id`   Texto          Identificador único del cliente.
  `first_name`    Texto          Nombre del cliente.
  `last_name`     Texto          Apellido del cliente.
  `phone`         Texto          Número de teléfono.
  `email`         Texto          Dirección de correo electrónico.
  `street`        Texto          Calle y domicilio del cliente.
  `city`          Texto          Ciudad de residencia.
  `state`         Texto          Estado de residencia.
  `zip_code`      Entero         Código postal.

### 2.4. Order_items

**Descripción:** contiene el detalle de los artículos incluidos en cada
pedido, con información sobre productos, cantidades, precios y
descuentos.

-   **Cantidad de variables:** 6
-   **Cantidad de filas:** 4.722

  -----------------------------------------------------------------------
  Variable                Tipo de dato            Descripción
  ----------------------- ----------------------- -----------------------
  `order_id`              Texto                   Identificador del
                                                  pedido al que pertenece
                                                  el artículo.

  `item_id`               Texto                   Identificador del
                                                  artículo dentro del
                                                  pedido.

  `product_id`            Texto                   Identificador del
                                                  producto vendido.

  `quantity`              Entero                  Cantidad de unidades
                                                  del producto incluidas
                                                  en el pedido.

  `list_price`            Moneda                  Precio de lista
                                                  unitario aplicado al
                                                  producto en el momento
                                                  de la venta.

  `discount`              Porcentaje              Descuento aplicado al
                                                  precio de lista,
                                                  expresado como
                                                  proporción (por
                                                  ejemplo, 0,10 equivale
                                                  al 10 %).
  -----------------------------------------------------------------------

### 2.5. Orders

**Descripción:** contiene información general de los pedidos, incluyendo
fechas, estado, cliente, tienda y vendedor responsable.

-   **Cantidad de variables:** 8
-   **Cantidad de filas:** 1.615

  -----------------------------------------------------------------------
  Variable                Tipo de dato            Descripción
  ----------------------- ----------------------- -----------------------
  `order_id`              Texto                   Identificador único del
                                                  pedido.

  `customer_id`           Texto                   Identificador del
                                                  cliente que realizó la
                                                  compra.

  `order_status`          Texto                   Estado del pedido: 1
                                                  (pendiente), 2 (en
                                                  proceso), 3 (rechazado)
                                                  y 4 (completado).

  `order_date`            Fecha                   Fecha en la que se
                                                  realizó el pedido.

  `required_date`         Fecha                   Fecha requerida para el
                                                  envío del pedido.

  `shipped_date`          Fecha                   Fecha en la que el
                                                  pedido fue despachado.

  `store_id`              Texto                   Identificador de la
                                                  tienda donde se
                                                  registró la venta.

  `staff_id`              Texto                   Identificador del
                                                  empleado que gestionó
                                                  el pedido.
  -----------------------------------------------------------------------

### 2.6. Products

**Descripción:** contiene el catálogo de productos comercializados por
la empresa y sus principales características.

-   **Cantidad de variables:** 6
-   **Cantidad de filas:** 321

  -----------------------------------------------------------------------
  Variable                Tipo de dato            Descripción
  ----------------------- ----------------------- -----------------------
  `product_id`            Texto                   Identificador único del
                                                  producto.

  `product_name`          Texto                   Nombre del producto.

  `brand_id`              Texto                   Identificador de la
                                                  marca a la que
                                                  pertenece.

  `category_id`           Texto                   Identificador de la
                                                  categoría del producto.

  `model_year`            Entero                  Año del modelo del
                                                  producto.

  `list_price`            Moneda                  Precio de lista del
                                                  producto registrado en
                                                  el catálogo.
  -----------------------------------------------------------------------

### 2.7. Staffs

**Descripción:** contiene información de los empleados, su asignación a
las tiendas y la relación jerárquica con sus responsables.

-   **Cantidad de variables:** 8
-   **Cantidad de filas:** 10

  -----------------------------------------------------------------------
  Variable                Tipo de dato            Descripción
  ----------------------- ----------------------- -----------------------
  `staff_id`              Texto                   Identificador único del
                                                  empleado.

  `first_name`            Texto                   Nombre del empleado.

  `last_name`             Texto                   Apellido del empleado.

  `email`                 Texto                   Dirección de correo
                                                  electrónico.

  `phone`                 Texto                   Número de teléfono.

  `active`                Entero                  Indicador de actividad
                                                  del empleado: 1
                                                  (activo) y 0
                                                  (inactivo).

  `store_id`              Texto                   Identificador de la
                                                  tienda a la que está
                                                  asignado.

  `manager_id`            Texto                   Identificador del
                                                  gerente o supervisor
                                                  correspondiente.
  -----------------------------------------------------------------------

### 2.8. Stocks

**Descripción:** contiene las cantidades disponibles de cada producto en
cada tienda.

-   **Cantidad de variables:** 3
-   **Cantidad de filas:** 939

  -----------------------------------------------------------------------
  Variable                Tipo de dato            Descripción
  ----------------------- ----------------------- -----------------------
  `store_id`              Texto                   Identificador de la
                                                  tienda.

  `product_id`            Texto                   Identificador del
                                                  producto.

  `quantity`              Entero                  Cantidad de unidades
                                                  disponibles del
                                                  producto en esa tienda.
  -----------------------------------------------------------------------

### 2.9. Stores

**Descripción:** contiene información de identificación, contacto y
ubicación de las tiendas.

-   **Cantidad de variables:** 8
-   **Cantidad de filas:** 3

  Variable       Tipo de dato   Descripción
  -------------- -------------- ------------------------------------
  `store_id`     Texto          Identificador único de la tienda.
  `store_name`   Texto          Nombre de la tienda.
  `phone`        Texto          Número de teléfono de la tienda.
  `email`        Texto          Dirección de correo electrónico.
  `street`       Texto          Calle y dirección de la tienda.
  `city`         Texto          Ciudad donde se encuentra ubicada.
  `state`        Texto          Estado.
  `zip_code`     Entero         Código postal.

## 3. Consideraciones sobre los datos

-   Los identificadores (`*_id`) se tipificaron como texto para
    preservar su función de claves y evitar que Power BI los interprete
    como valores numéricos para operaciones aritméticas.
-   Los campos de fecha se utilizaron para el análisis temporal y la
    evaluación de los plazos de envío.
-   Los campos monetarios permiten analizar precios e importes asociados
    a las ventas.
-   El campo `discount` representa una proporción: por ejemplo, `0,10`
    equivale a un descuento del 10 %.
-   El campo `order_status` identifica el estado de cada pedido mediante
    los códigos indicados en la descripción de la tabla Orders.
-   La tabla Stocks registra cantidades disponibles por combinación de
    tienda y producto.

## 4. Relaciones entre las tablas

Las tablas contienen identificadores que permiten relacionar la
información y construir un modelo integrado para el análisis.

Las principales claves utilizadas son:

  Tabla de origen   Variable        Tabla relacionada   Variable
  ----------------- --------------- ------------------- ---------------
  Orders            `customer_id`   Customers           `customer_id`
  Orders            `store_id`      Stores              `store_id`
  Orders            `staff_id`      Staffs              `staff_id`
  Orders            `order_id`      Order_items         `order_id`
  Order_items       `product_id`    Products            `product_id`
  Products          `brand_id`      Brands              `brand_id`
  Products          `category_id`   Categories          `category_id`
  Stocks            `store_id`      Stores              `store_id`
  Stocks            `product_id`    Products            `product_id`

Estas relaciones permiten integrar la información comercial y de
inventario para analizar el desempeño de las tiendas, productos,
clientes y vendedores.

------------------------------------------------------------------------

**Proyecto:** Bike Store -- Análisis de ventas y desempeño comercial\
**Herramienta principal:** Power BI\
**Fuente de datos:** [Kaggle -- Bike Store Relational
Database](https://www.kaggle.com/datasets/dillonmyrick/bike-store-sample-database)
