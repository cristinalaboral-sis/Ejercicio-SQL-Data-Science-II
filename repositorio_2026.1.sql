-- ============================================================
-- EJERCICIO PRÁCTICO SQL - DATA SCIENCE II
-- Motor: SQLite
-- ============================================================


-- ============================================================
-- PUNTO 1 - CONFIGURACIÓN
-- ============================================================
-- La base de datos SQLite se almacena en el archivo:
-- repositorio_2026.db
--
-- SQLite no requiere CREATE DATABASE, USE ni GO.


-- ============================================================
-- CREACIÓN DE LA TABLA
-- ============================================================

CREATE TABLE ventas_tecnologia
(
    id_venta INTEGER PRIMARY KEY AUTOINCREMENT,
    producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precio_unitario DECIMAL(10,2) NOT NULL,
    cantidad INTEGER NOT NULL,
    fecha DATE DEFAULT CURRENT_DATE,
    pais VARCHAR(100)
);


-- ============================================================
-- CARGA DE DATOS
-- ============================================================

INSERT INTO ventas_tecnologia
    (producto, categoria, precio_unitario, cantidad, pais, fecha)
VALUES
    ('Laptop Pro 15', 'Computadoras', 1200.00, 2, 'Argentina', '2026-08-01'),
    ('Laptop Pro 15', 'Computadoras', 1200.00, 2, 'Colombia', '2026-08-01'),
    ('Mouse Inalámbrico', 'Accesorios', 25.50, 10, 'Chile', '2026-08-02'),
    ('Monitor 27 Pulgadas', NULL, 350.00, 1, 'Uruguay', '2026-08-03'),
    ('Teclado Mecánico', 'Accesorios', 85.00, 5, 'Argentina', '2026-08-04'),
    ('Servidor Rack 2U', 'Infraestructura', 4500.00, 1, 'Paraguay', '2026-08-05'),
    ('Disco SSD 1TB', NULL, 95.00, 8, 'Argentina', '2026-08-06'),
    ('Auriculares Bluetooth', 'Audio', 60.00, 3, 'Chile', '2026-08-07'),
    ('Switch 24 Puertos', 'Redes', 210.00, 4, 'Uruguay', '2026-08-08'),
    ('Webcam Full HD', 'Accesorios', 45.00, 6, 'Paraguay', '2026-08-09'),
    ('Tablet 10 Pulgadas', 'Dispositivos', 300.00, 2, 'Argentina', '2026-08-10'),
    ('Servidor Enterprise Blade', 'Infraestructura', 6000.00, 2, 'Argentina', '2026-08-11');


-- ============================================================
-- PUNTO 2 - SELECCIÓN SIMPLE
-- ============================================================

-- ¿Qué productos tenemos y cuál es su precio,
-- ordenados alfabéticamente por nombre?

SELECT
    producto,
    precio_unitario
FROM ventas_tecnologia
ORDER BY producto ASC;


-- ============================================================
-- PUNTO 3 - FILTRADO CRÍTICO
-- ============================================================

-- ¿Qué ventas fueron realizadas en Colombia
-- con un precio unitario mayor a 500?

SELECT
    *
FROM ventas_tecnologia
WHERE pais = 'Colombia'
  AND precio_unitario > 500;


-- ============================================================
-- PUNTO 4 - BÚSQUEDA DE NULOS
-- ============================================================

-- ¿Existen registros donde la categoría no fue informada?

SELECT
    *
FROM ventas_tecnologia
WHERE categoria IS NULL;


-- ============================================================
-- PUNTO 5 - ANÁLISIS DE RENDIMIENTO
-- ============================================================

-- ¿Cuál es el total de ingresos generado por cada categoría?

SELECT
    categoria,
    SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria;


-- ============================================================
-- PUNTO 6 - FILTRO DE ÉLITE (HAVING)
-- ============================================================

-- ¿Qué categorías han generado más de $10.000
-- en ingresos totales?

SELECT
    categoria,
    SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria
HAVING SUM(cantidad * precio_unitario) > 10000;