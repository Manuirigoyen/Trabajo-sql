create schema facturacion_1;
use facturacion_1;

-- 
-- TABLE: E01_CLIENTE 
--
CREATE TABLE E01_CLIENTE(
    nro_cliente    INTEGER        NOT NULL,
    nombre         VARCHAR(45)    NOT NULL,
    apellido       VARCHAR(45)    NOT NULL,
    direccion      VARCHAR(45)    NOT NULL,
    activo         SMALLINT       NOT NULL,
    CONSTRAINT PK_E01_CLIENTE PRIMARY KEY (nro_cliente)
);
-- 
-- TABLE: E01_DETALLE_FACTURA 
--
CREATE TABLE E01_DETALLE_FACTURA(
    nro_factura        INTEGER    NOT NULL,
    codigo_producto    INTEGER    NOT NULL,
    nro_item           INTEGER    NOT NULL,
    cantidad           FLOAT      NOT NULL,
    CONSTRAINT PK_E01_DETALLE_FACTURA PRIMARY KEY (nro_factura, codigo_producto)
);
-- 
-- TABLE: E01_FACTURA 
--
CREATE TABLE E01_FACTURA(
    nro_factura      INTEGER    NOT NULL,
    fecha            DATE       NOT NULL,
    total_sin_iva    DOUBLE     NOT NULL,
    iva              DOUBLE     NOT NULL,
    total_con_iva    DOUBLE,
    nro_cliente      INTEGER    NOT NULL,
    CONSTRAINT PK_E01_FACTURA PRIMARY KEY (nro_factura)
);
-- 
-- TABLE: E01_PRODUCTO 
--
CREATE TABLE E01_PRODUCTO(
    codigo_producto    INTEGER        NOT NULL,
    marca              VARCHAR(45)    NOT NULL,
    nombre             VARCHAR(45)    NOT NULL,
    descripcion        VARCHAR(45)    NOT NULL,
    precio             FLOAT          NOT NULL,
    stock              INTEGER        NOT NULL,
    CONSTRAINT PK_E01_PRODUCTO PRIMARY KEY (codigo_producto)
);
-- 
-- TABLE: E01_TELEFONO 
--
CREATE TABLE E01_TELEFONO(
    codigo_area     INTEGER    NOT NULL,
    nro_telefono    INTEGER    NOT NULL,
    tipo            CHAR(1)    NOT NULL,
    nro_cliente     INTEGER    NOT NULL,
    CONSTRAINT PK_E01_TELEFONO PRIMARY KEY (codigo_area, nro_telefono)
);
-- 
-- TABLE: E01_DETALLE_FACTURA 
--
ALTER TABLE E01_DETALLE_FACTURA ADD CONSTRAINT FK_E01_DETALLE_FACTURA_PRODUCTO
    FOREIGN KEY (codigo_producto)
    REFERENCES E01_PRODUCTO(codigo_producto)
;

ALTER TABLE E01_DETALLE_FACTURA ADD CONSTRAINT FK_E01_DETALLE_FACTURA_FACTURA 
    FOREIGN KEY (nro_factura)
    REFERENCES E01_FACTURA(nro_factura)
;
-- 
-- TABLE: E01_FACTURA 
--
ALTER TABLE E01_FACTURA ADD CONSTRAINT FK_E01_FACTURA_CLIENTE 
    FOREIGN KEY (nro_cliente)
    REFERENCES E01_CLIENTE(nro_cliente)
;
-- 
-- TABLE: E01_TELEFONO 
--
ALTER TABLE E01_TELEFONO ADD CONSTRAINT FK_E01_TELEFONO_CLIENTE 
    FOREIGN KEY (nro_cliente)
    REFERENCES E01_CLIENTE(nro_cliente)
;


-------------- TRABAJO PRACTICO DE CONSULTAS SQL ------------------

-- 1
SELECT * FROM E01_CLIENTE;

-- 2
SELECT nombre, apellido FROM E01_CLIENTE;

-- 3
SELECT nombre, precio, stock FROM E01_PRODUCTO;

-- 4
SELECT nombre, apellido, direccion 
FROM E01_CLIENTE 
WHERE activo > 100;

-- 5
SELECT * FROM E01_PRODUCTO 
WHERE precio > 800;

-- 6
SELECT * FROM E01_CLIENTE 
WHERE apellido LIKE 'M%';

-- 7
SELECT * FROM E01_PRODUCTO 
WHERE nombre LIKE '%meat%';

-- 8
SELECT DISTINCT marca FROM E01_PRODUCTO;

-- 9
SELECT * FROM E01_CLIENTE 
WHERE activo BETWEEN 50 AND 100;

-- 10
SELECT * FROM E01_PRODUCTO 
WHERE precio > 500 AND stock > 400;

-- 11
SELECT * FROM E01_CLIENTE 
WHERE apellido IN ('Rose','Allen');

-- 12
SELECT * FROM E01_CLIENTE 
WHERE nombre LIKE '%a%';

-- 13
SELECT * FROM E01_PRODUCTO 
WHERE precio BETWEEN 200 AND 600;

-- 14
SELECT * FROM E01_PRODUCTO
WHERE stock < 100;

-- 15
SELECT * FROM E01_CLIENTE 
WHERE direccion LIKE '%Avenida%';

-- 16
SELECT * FROM E01_PRODUCTO
WHERE descripcion LIKE '%Nulla%';

-- 17
SELECT * FROM E01_PRODUCTO 
WHERE precio < 300 OR stock > 900;

-- 18
SELECT * FROM E01_CLIENTE 
WHERE activo IN (0,50, 100);

-- 19
SELECT * FROM E01_PRODUCTO 
WHERE marca LIKE '%Company';

-- 20
SELECT * FROM E01_CLIENTE 
WHERE nombre LIKE 'C%' AND activo > 80;

-- 21
SELECT * FROM E01_PRODUCTO 
ORDER BY precio DESC;

-- 22
SELECT * FROM E01_CLIENTE 
ORDER BY nro_cliente ASC 
LIMIT 10;

-- 23
SELECT * FROM E01_PRODUCTO ORDER BY precio DESC LIMIT 1; -- más caro
SELECT * FROM E01_PRODUCTO ORDER BY precio ASC LIMIT 1;  -- más barato

-- 24
SELECT COUNT(*) AS total_clientes FROM E01_CLIENTE;

-- 25
SELECT COUNT(*) AS productos_caros 
FROM E01_PRODUCTO 
WHERE precio > 500;

-- 26
SELECT AVG(precio) AS promedio_precio 
FROM E01_PRODUCTO;

-- 27 
SELECT SUM(stock) AS stock_total 
FROM E01_PRODUCTO;

-- 28
INSERT INTO E01_CLIENTE (nro_cliente, nombre, apellido, direccion, activo)
VALUES (101, 'Carlos', 'López', 'Avenida Siempre Viva 123', 120),
       (102, 'María', 'García', 'Calle San Martín 456', 80);

-- 29
INSERT INTO E01_PRODUCTO (codigo_producto, marca, nombre, descripcion, precio, stock)
VALUES 
(101, 'Acme', 'SuperMeat', 'Carne premium sin grasa', 950, 150),
(102, 'GoodFood', 'VeggieDelight', 'Verduras frescas y orgánicas', 450, 500);

-- 30
UPDATE E01_CLIENTE 
SET direccion = 'Nueva Dirección 789' 
WHERE nro_cliente = 101;

-- 31
UPDATE E01_PRODUCTO 
SET stock = stock - 10 
WHERE codigo_producto = 201;

-- 32
SET SQL_SAFE_UPDATES = 0;  -- desactivo el modo seguro temporalmente

UPDATE E01_PRODUCTO
SET precio = precio * 1.10
WHERE marca = 'Acme';

SET SQL_SAFE_UPDATES = 1;  -- lo vuelvo a activar

-- 33
DELETE FROM E01_CLIENTE
WHERE nro_cliente = 102;

-- 34
DELETE FROM E01_PRODUCTO
WHERE codigo_producto = 98;

