USE db_kawsay;

-- =========================================================================
-- 1. DATOS PARA LA TABLA MAESTRA (10 Clientes Mayoristas)
-- =========================================================================
INSERT INTO clientes_maestro (id_cliente, razon_social, ruc, direccion, estado_cliente) VALUES
(1, 'Frutos del Perú S.A.C.', '20554433221', 'Av. La Mar 1250, Lima', 'ACTIVO'),
(2, 'Exportaciones Cañete EIRL', '20112233445', 'Jr. Puno 340, Imperial', 'ACTIVO'),
(3, 'Agroindustrias San José', '20998877665', 'Carretera Panamericana Sur Km 140', 'ACTIVO'),
(4, 'Jugos del Valle Mayorista', '20445566778', 'Av. Industrial 455, Ate', 'ACTIVO'),
(5, 'Concentrados Imperiales S.A.', '20334422119', 'Calle Las Casuarinas 780, Cañete', 'ACTIVO'),
(6, 'Distribuidora El Sol', '20776655443', 'Av. Grau 910, Lunahuaná', 'ACTIVO'),
(7, 'EcoFrutas del Sur S.A.C.', '20665544332', 'Mz. D Lote 12, Nuevo Imperial', 'ACTIVO'),
(8, 'BioMaracuyá Export', '20887766554', 'Av. Salaverry 2600, San Isidro', 'ACTIVO'),
(9, 'Alimentos Procesados Cañete', '20223344556', 'Jr. Bolognesi 120, Mala', 'ACTIVO'),
(10, 'Supermercados de la Costa', '20556677889', 'Av. Benavides 4100, Surco', 'ACTIVO');

-- =========================================================================
-- 2. DATOS PARA LA TABLA TRANSACCIONAL (10 Ventas - Cabecera)
-- =========================================================================
INSERT INTO ventas (id_venta, id_cliente, numero_comprobante, subtotal, igv, total_neto) VALUES
(1, 1, 'F001-000001', 5000.00, 900.00, 5900.00),
(2, 2, 'F001-000002', 3200.00, 576.00, 3776.00),
(3, 3, 'F001-000003', 7500.00, 1350.00, 8850.00),
(4, 4, 'F001-000004', 1200.00, 216.00, 1416.00),
(5, 5, 'F001-000005', 9600.00, 1728.00, 11328.00),
(6, 6, 'F001-000006', 4300.00, 774.00, 5074.00),
(7, 7, 'F001-000007', 2800.00, 504.00, 3304.00),
(8, 8, 'F001-000008', 11500.00, 2070.00, 13570.00),
(9, 9, 'F001-000009', 6100.00, 1098.00, 7198.00),
(10, 10, 'F001-000010', 8400.00, 1512.00, 9912.00);

-- =========================================================================
-- 3. DATOS PARA EL DETALLE (10 filas con casos de Multi-Detalle para la rúbrica)
-- =========================================================================
INSERT INTO detalle_ventas (id_venta, id_producto, cantidad_kg, precio_unitario_kg, importe_subtotal) VALUES
(1, 1, 1000.00, 3.50, 3500.00), -- 🌟 Factura 1 / Item 1
(1, 2, 500.00, 3.00, 1500.00),  -- 🌟 Factura 1 / Item 2 (Cumple "Venta con más de un detalle")
(2, 1, 800.00, 4.00, 3200.00),
(3, 2, 1500.00, 5.00, 7500.00),
(4, 3, 400.00, 3.00, 1200.00),
(5, 1, 2000.00, 4.80, 9600.00),
(6, 2, 1000.00, 4.30, 4300.00),
(7, 3, 700.00, 4.00, 2800.00),
(8, 1, 3000.00, 3.50, 10500.00),
(8, 2, 250.00, 4.00, 1000.00),  -- 🌟 Factura 8 / Item 2 (Otro caso de multi-detalle)
(9, 2, 1220.00, 5.00, 6100.00),
(10, 1, 2100.00, 4.00, 8400.00);