-- =========================================================================
-- 1. CREACIÓN Y SELECCIÓN DE LA BASE DE DATOS (Desde Cero)
-- =========================================================================
CREATE DATABASE IF NOT EXISTS db_kawsay;
USE db_kawsay;

-- =========================================================================
-- 2. CONTROL DE INTEGRIDAD (Borrado preventivo si ya existieran)
-- =========================================================================
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS detalle_ventas;
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS clientes_maestro;
SET FOREIGN_KEY_CHECKS = 1;

-- =========================================================================
-- 3. CREACIÓN DE LA TABLA MAESTRA (Clientes)
-- =========================================================================
CREATE TABLE clientes_maestro (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    razon_social VARCHAR(150) NOT NULL,
    ruc CHAR(11) NOT NULL UNIQUE,
    direccion VARCHAR(200) NOT NULL,
    estado_cliente VARCHAR(20) DEFAULT 'ACTIVO'
);

-- =========================================================================
-- 4. CREACIÓN DE LA TABLA TRANSACCIONAL (Ventas Cabecera)
-- =========================================================================
CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_emision DATETIME DEFAULT CURRENT_TIMESTAMP,
    numero_comprobante VARCHAR(20) NOT NULL UNIQUE,
    subtotal DECIMAL(10,2) NOT NULL,
    igv DECIMAL(10,2) NOT NULL,
    total_neto DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_venta_cliente FOREIGN KEY (id_cliente) REFERENCES clientes_maestro(id_cliente)
);

-- =========================================================================
-- 5. CREACIÓN DE LA TABLA TRANSACCIONAL DETALLE (Relación Maestro-Detalle)
-- =========================================================================
CREATE TABLE detalle_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL, -- Se asociará con tu tabla de productos de maracuyá
    cantidad_kg DECIMAL(10,2) NOT NULL,
    precio_unitario_kg DECIMAL(10,2) NOT NULL,
    importe_subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_detalle_venta FOREIGN KEY (id_venta) REFERENCES ventas(id_venta) ON DELETE CASCADE
);
