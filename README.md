# Ejercicio SQL - Data Science II

## Descripción

Ejercicio práctico de SQL correspondiente al curso Data Science II.

El proyecto utiliza SQLite como motor de base de datos y contiene consultas de selección, filtrado, búsqueda de valores nulos, agregación y utilización de HAVING.

## Motor utilizado

- SQLite

## Tabla utilizada

La tabla principal del ejercicio es:

`ventas_tecnologia`

### Campos

- `id_venta`: identificador único de la venta.
- `producto`: nombre del producto.
- `categoria`: categoría del producto.
- `precio_unitario`: precio de cada unidad.
- `cantidad`: cantidad vendida.
- `fecha`: fecha de la venta.
- `pais`: país donde se realizó la venta.

## Consultas realizadas

### Punto 1 - Configuración

Configuración de la estructura de la base de datos utilizando SQLite y creación de la tabla `ventas_tecnologia`.

### Punto 2 - Selección Simple

Obtención del nombre de los productos y su precio, ordenados alfabéticamente por nombre.

### Punto 3 - Filtrado Crítico

Identificación de las ventas realizadas en Colombia cuyo precio unitario es mayor a 500.

### Punto 4 - Búsqueda de Nulos

Identificación de registros donde la categoría tiene un valor `NULL`.

### Punto 5 - Análisis de Rendimiento

Cálculo del total de ingresos por categoría utilizando:

`SUM(cantidad * precio_unitario)`

junto con `GROUP BY`.

El resultado se presenta mediante el alias:

`ingresos_totales`

### Punto 6 - Filtro de Élite

Identificación de las categorías que generan más de $10.000 en ingresos totales utilizando `HAVING`.

## Estructura del proyecto

```text
Ejercicio-SQL-Data-Science-II/
│
├── README.md
└── repositorio_2026.sql
