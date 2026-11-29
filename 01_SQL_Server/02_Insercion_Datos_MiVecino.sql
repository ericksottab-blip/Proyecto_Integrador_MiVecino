USE master;
GO

-- Datos iniciales: CLIENTE
INSERT INTO dbo.CLIENTE (id_Cliente, nombre, telefono, direccion)
VALUES (1, N'Carlos Mendoza', N'987654321', N'Av. Los Olivos 101'),

(2, N'María Salazar', N'987654322', N'Av. Universitaria 202'),

(3, N'José Ramírez', N'987654323', N'Jr. Lima 303'),

(4, N'Ana Castillo', N'987654324', N'Av. Perú 404'),

(5, N'Luis Gómez', N'987654325', N'Jr. Comercio 505'),

(6, N'Daniela Flores', N'987654326', N'Av. Central 606'),

(7, N'Miguel Vargas', N'987654327', N'Av. Primavera 707'),

(8, N'Valeria Medina', N'987654328', N'Jr. Callao 808'),

(9, N'Jorge Navarro', N'987654329', N'Av. San Martín 909'),

(10, N'Camila Ríos', N'987654330', N'Jr. Libertad 1010'),

(11, N'Pedro Huamán', N'987654331', N'Av. Grau 1111'),

(12, N'Lucía Torres', N'987654332', N'Jr. Ayacucho 1212'),

(13, N'Ricardo Chávez', N'987654333', N'Av. Arequipa 1313'),

(14, N'Gabriela Paredes', N'987654334', N'Jr. Puno 1414'),

(15, N'Diego Cárdenas', N'987654335', N'Av. Colonial 1515'),

(16, N'Andrea Espinoza', N'987654336', N'Jr. Huánuco 1616');
GO

-- Datos iniciales: TRABAJADOR
INSERT INTO dbo.TRABAJADOR (id_trabajador, nombre, apellidos, cargo, turno, estado, id_encargado)
VALUES (1,N'María Fernanda',N'López Ruiz',N'Encargado',N'Mañana',N'Activo',NULL),

(2,N'Ana Sofía',N'Ramírez Castillo',N'Caja',N'Mañana',N'Activo',1),

(3,N'Juan Carlos',N'Pérez Gómez',N'Multifuncional',N'Tarde',N'Activo',1),

(4,N'Luis Alberto',N'Sánchez Torres',N'Multifuncional',N'Mañana',N'Activo',1);
GO

-- Datos iniciales: ENCARGADO
INSERT INTO dbo.ENCARGADO (TRABAJADOR_id_trabajador)
VALUES (1);
GO

-- Datos iniciales: CAJERO
INSERT INTO dbo.CAJERO (TRABAJADOR_id_trabajador, num_caja, monto_apertura)
VALUES (2, 1, 300.00);
GO

-- Datos iniciales: MULTIFUNCIONAL
INSERT INTO dbo.MULTIFUNCIONAL (TRABAJADOR_id_trabajador)
VALUES (3),

(4);
GO

-- Datos iniciales: PAGO
INSERT INTO dbo.PAGO (id_pago, metodo_pago, monto)
VALUES (1, N'Efectivo', 15.00),

(2, N'Yape', 8.40),

(3, N'Efectivo', 12.00),

(4, N'Yape', 7.00),

(5, N'Efectivo', 10.20),

(6, N'Yape', 6.00),

(7, N'Efectivo', 9.00),

(8, N'Yape', 5.50),

(9, N'Efectivo', 14.00),

(10, N'Yape', 7.50),

(11, N'Efectivo', 11.00),

(12, N'Yape', 6.80),

(13, N'Efectivo', 13.50),

(14, N'Yape', 8.00),

(15, N'Efectivo', 10.00),

(16, N'Yape', 12.50);
GO

-- Datos iniciales: EFECTIVO
INSERT INTO dbo.EFECTIVO (PAGO_id_pago)
VALUES (1),

(3),

(5),

(7),

(9),

(11),

(13),

(15);
GO

-- Datos iniciales: YAPE
INSERT INTO dbo.YAPE (numero_operacion, PAGO_id_pago)
VALUES (N'YP001', 2),

(N'YP002', 4),

(N'YP003', 6),

(N'YP004',8),

(N'YP005',10),

(N'YP006',12),

(N'YP007',14),

(N'YP008',16);
GO

-- Datos iniciales: CATEGORIA
INSERT INTO dbo.CATEGORIA (id_categoria, nombre_categoria, descripcion, estado)
VALUES (1, N'Abarrotes', N'Productos básicos de consumo diario', N'Activo'),

(2, N'Bebidas', N'Gaseosas, jugos y agua', N'Activo'),

(3, N'Snacks', N'Golosinas y productos ligeros', N'Activo'),

(4, N'Lácteos', N'Productos derivados de la leche', N'Activo'),

(5, N'Limpieza', N'Productos de aseo del hogar', N'Activo');
GO

-- Datos iniciales: PRODUCTO
INSERT INTO dbo.PRODUCTO (id_producto, nombre, precio, CATEGORIA_id_categoria)
VALUES (1, N'Arroz Costeño', 4.50, 1),

(2, N'Azúcar 1kg', 4.20, 1),

(3, N'Gaseosa', 3.00, 2),

(4, N'Doritos', 1.70, 3),

(5, N'Inka Chips', 2.00, 3),

(6, N'Pringles', 7.00, 3),

(7, N'Leche Gloria', 4.50, 4),

(8, N'Yogurt Fresa', 3.80, 4),

(9, N'Detergente Ariel', 8.50, 5),

(10, N'Lavavajilla Sapolio', 4.20, 5),

(11, N'Agua San Luis', 2.00, 2),

(12, N'Jugo Frugos', 3.50, 2),

(13, N'Galletas Oreo', 2.50, 3),

(14, N'Chocolate Sublime', 1.50, 3),

(15, N'Fideos Don Vittorio', 3.20, 1),

(16, N'Aceite Primor 1L', 9.50, 1);
GO

-- Datos iniciales: PROVEEDOR
INSERT INTO dbo.PROVEEDOR (id_proveedor, nombre_proveedor, RUC, frecuencia_entrega)
VALUES (1, N'COCA-COLA SERVICIOS DE PERU S.A', N'20415932376', N'Semanal'),

(2, N'BACKUS Y JOHNSTON S.A.A', N'20100113610', N'Semanal'),

(3, N'MOLITALIA S.A', N'20100035121', N'Semanal'),

(4, N'ALICORP S.A.A', N'20100055237', N'Semanal'),

(5, N'GLORIA S.A.', N'20100190797', N'Semanal');
GO

-- Datos iniciales: PROVEEDOR_PRODUCTO
INSERT INTO dbo.PROVEEDOR_PRODUCTO (PROVEEDOR_id_proveedor, PRODUCTO_id_producto, fecha_entrega, cantidad, costo_unitario)
VALUES (3, 1, N'2026-04-10 08:00:00', 50, 3.80),

(4, 2, N'2026-04-10 08:30:00', 40, 3.50),

(1, 3, N'2026-04-10 09:00:00', 100, 2.20),

(4, 4, N'2026-04-10 09:30:00', 60, 1.20),

(4, 5, N'2026-04-10 10:00:00', 50, 1.50),

(4, 6, N'2026-04-10 10:30:00', 30, 5.50),

(5,7,N'2026-04-11 08:00:00',40,3.80),

(5,8,N'2026-04-11 08:15:00',30,3.00),

(4,9,N'2026-04-11 08:30:00',20,7.20),

(4,10,N'2026-04-11 08:45:00',25,3.50),

(1,11,N'2026-04-11 09:00:00',80,1.20),

(1,12,N'2026-04-11 09:15:00',60,2.40),

(3,13,N'2026-04-11 09:30:00',50,1.80),

(3,14,N'2026-04-11 09:45:00',70,1.00),

(3,15,N'2026-04-11 10:00:00',45,2.40),

(4,16,N'2026-04-11 10:15:00',35,8.00);
GO

SET IDENTITY_INSERT dbo.VENTA ON;
GO

-- Datos iniciales: VENTA
INSERT INTO dbo.VENTA (id_venta, fecha, total, CLIENTE_id_Cliente,

 CAJERO_TRABAJADOR_id_trabajador, PAGO_id_pago)
VALUES (1,N'2026-04-16 10:00:00',15.00,1,2,1),

(2,N'2026-04-16 10:15:00',8.40,2,2,2),

(3,N'2026-04-16 11:00:00',12.00,3,2,3),

(4,N'2026-04-16 11:30:00',7.00,4,2,4),

(5,N'2026-04-16 12:00:00',10.20,5,2,5),

(6,N'2026-04-16 12:30:00',6.00,6,2,6),

(7,N'2026-04-16 13:00:00',9.00,7,2,7),

(8,N'2026-04-16 13:15:00',5.50,8,2,8),

(9,N'2026-04-16 13:30:00',14.00,9,2,9),

(10,N'2026-04-16 13:45:00',7.50,10,2,10),

(11,N'2026-04-16 14:00:00',11.00,11,2,11),

(12,N'2026-04-16 14:15:00',6.80,12,2,12),

(13,N'2026-04-16 14:30:00',13.50,13,2,13),

(14,N'2026-04-16 14:45:00',8.00,14,2,14),

(15,N'2026-04-16 15:00:00',10.00,15,2,15),

(16,N'2026-04-16 15:15:00',12.50,16,2,16);
GO

SET IDENTITY_INSERT dbo.VENTA OFF;
GO

-- Datos iniciales: DETALLE_VENTA
INSERT INTO dbo.DETALLE_VENTA (PRODUCTO_id_producto, VENTA_id_venta,

 Cantidad, precio_unitario, subtotal)
VALUES (1,1,2,4.50,9.00),

(3,1,2,3.00,6.00),

(2,2,2,4.20,8.40),

(6,3,1,7.00,7.00),

(5,3,1,2.00,2.00),

(4,3,1,3.00,3.00),

(6,4,1,7.00,7.00),

(3,5,2,3.00,6.00),

(5,5,2,2.10,4.20),

(3,6,2,3.00,6.00),

(11,7,2,2.00,4.00),

(13,7,2,2.50,5.00),

(14,8,1,1.50,1.50),

(8,8,1,4.00,4.00),

(16,9,1,9.50,9.50),

(13,9,1,2.50,2.50),

(14,9,1,2.00,2.00),

(12,10,2,3.75,7.50),

(15,11,2,3.20,6.40),

(11,11,2,2.30,4.60),

(7,12,1,4.50,4.50),

(14,12,1,2.30,2.30),

(16,13,1,9.50,9.50),

(11,13,2,2.00,4.00),

(8,14,1,4.00,4.00),

(13,14,1,2.50,2.50),

(14,14,1,1.50,1.50),

(9,15,1,8.50,8.50),

(14,15,1,1.50,1.50),

(7,16,1,4.50,4.50),

(12,16,1,3.50,3.50),

(13,16,1,2.50,2.50),

(14,16,1,2.00,2.00);
GO

-- Datos iniciales: REGISTRO_MANTENIMIENTO
INSERT INTO dbo.REGISTRO_MANTENIMIENTO (id_mantenimiento, fecha, descripcion, estado,

 MULTIFUNCIONAL_TRABAJADOR_id_trabajador)
VALUES (1,N'2026-04-28 08:00:00',N'Limpieza de almacén',N'Finalizado',3),

(2,N'2026-04-28 09:00:00',N'Relleno de estantes',N'Finalizado',3),

(3,N'2026-04-28 10:00:00',N'Verificación de productos caducados',N'En proceso',4),

(4,N'2026-04-30 08:00:00',N'Limpieza de almacén',N'Pendiente',4),

(5,N'2026-04-30 09:00:00',N'Relleno de estantes',N'Finalizado',3),

(6,N'2026-04-30 10:00:00',N'Verificación de productos caducados',N'En proceso',4),

(7,N'2026-05-01 08:00:00',N'Limpieza de vitrinas',N'Finalizado',3),

(8,N'2026-05-01 09:00:00',N'Ordenamiento de almacén',N'Finalizado',4),

(9,N'2026-05-01 10:00:00',N'Reposición de productos',N'En proceso',3),

(10,N'2026-05-02 08:00:00',N'Limpieza general',N'Pendiente',4),

(11,N'2026-05-02 09:00:00',N'Inventario de productos',N'Finalizado',3),

(12,N'2026-05-02 10:00:00',N'Revisión de vencimientos',N'En proceso',4),

(13,N'2026-05-03 08:00:00',N'Limpieza de almacén',N'Finalizado',3),

(14,N'2026-05-03 09:00:00',N'Reposición de estantes',N'Pendiente',4),

(15,N'2026-05-03 10:00:00',N'Control de inventario',N'Finalizado',3),

(16,N'2026-05-04 08:00:00',N'Revisión de productos dañados',N'En proceso',4);
GO