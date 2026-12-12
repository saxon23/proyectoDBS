-- ============================================================================
-- Archivo: 01_inserts.sql
-- Proyecto: Sistema de Pedidos y Entregas a Domicilio (Domigo / proyDB)
-- Motor: Oracle Database 21c / Oracle APEX SQL Workshop
-- ============================================================================
-- Descripción:
--   Carga de datos de prueba realistas y coherentes para las 34 tablas del
--   esquema, respetando estrictamente el orden de llaves foráneas, las
--   restricciones UNIQUE (correo, telefono, rfc, placa, codigo) y formatos
--   explícitos TO_DATE / TO_TIMESTAMP independientes de NLS.
--
-- Nota de ejecución:
--   Los IDs semilla ocupan el rango 1..99 para evitar colisiones con las
--   secuencias (START WITH 100) definidas en programming/01_sequences_triggers.sql.
--   Ejecutar después del DDL y de 01_sequences_triggers.sql (y antes de
--   03_plsql_negocio.sql).
-- ============================================================================

-- ============================================================================
-- 1. MÓDULO 1: USUARIOS Y SUCURSALES (9 tablas)
-- ============================================================================

-- 1.1 USUARIO (14 registros: 1-3 Admins, 4-9 Clientes, 10-14 Repartidores)
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (1, 'Laura Méndez Ortega', 'laura.mendez@domigo.mx', '5510010001', TO_DATE('2025-01-10', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (2, 'Carlos Herrera Domínguez', 'carlos.herrera@domigo.mx', '5510010002', TO_DATE('2025-02-15', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (3, 'Sofía Ramírez Paredes', 'sofia.ramirez@domigo.mx', '5510010003', TO_DATE('2025-03-20', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (4, 'Ana Lucía Torres Vega', 'ana.torres@correo.mx', '5520020004', TO_DATE('2025-05-01', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (5, 'Diego Alejandro Morales Cruz', 'diego.morales@correo.mx', '5520020005', TO_DATE('2025-05-18', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (6, 'Valeria Castillo Navarro', 'valeria.castillo@correo.mx', '3320020006', TO_DATE('2025-06-12', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (7, 'Fernando Gómez Salinas', 'fernando.gomez@correo.mx', '8120020007', TO_DATE('2025-07-04', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (8, 'Mariana Delgado Ríos', 'mariana.delgado@correo.mx', '5520020008', TO_DATE('2025-08-22', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (9, 'Ricardo Vargas Peña', 'ricardo.vargas@correo.mx', '3320020009', TO_DATE('2025-09-10', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (10, 'Luis Eduardo Chávez Luna', 'luis.chavez@domigo.mx', '5530030010', TO_DATE('2025-04-01', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (11, 'Jorge Iván Mendoza Soto', 'jorge.mendoza@domigo.mx', '5530030011', TO_DATE('2025-04-15', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (12, 'Paola Andrea Guzmán Flores', 'paola.guzman@domigo.mx', '3330030012', TO_DATE('2025-05-10', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (13, 'Héctor Manuel Ruiz Campos', 'hector.ruiz@domigo.mx', '8130030013', TO_DATE('2025-06-01', 'YYYY-MM-DD'));
INSERT INTO USUARIO (id_usuario, nombre_completo, correo, telefono, fecha_registro)
VALUES (14, 'Daniela Ortiz Aguilar', 'daniela.ortiz@domigo.mx', '5530030014', TO_DATE('2025-07-19', 'YYYY-MM-DD'));

-- 1.2 ADMINISTRADOR (3 registros — primero raíz id_supervisa NULL)
INSERT INTO ADMINISTRADOR (id_usuario, nivel_acceso, id_supervisa)
VALUES (1, 'Global', NULL);
INSERT INTO ADMINISTRADOR (id_usuario, nivel_acceso, id_supervisa)
VALUES (2, 'Sucursal', 1);
INSERT INTO ADMINISTRADOR (id_usuario, nivel_acceso, id_supervisa)
VALUES (3, 'Soporte', 1);

-- 1.3 CLIENTE (6 registros)
INSERT INTO CLIENTE (id_usuario, puntos_fidelidad, fecha_nacimiento)
VALUES (4, 480, TO_DATE('1995-04-12', 'YYYY-MM-DD'));
INSERT INTO CLIENTE (id_usuario, puntos_fidelidad, fecha_nacimiento)
VALUES (5, 320, TO_DATE('1991-09-25', 'YYYY-MM-DD'));
INSERT INTO CLIENTE (id_usuario, puntos_fidelidad, fecha_nacimiento)
VALUES (6, 610, TO_DATE('1998-01-30', 'YYYY-MM-DD'));
INSERT INTO CLIENTE (id_usuario, puntos_fidelidad, fecha_nacimiento)
VALUES (7, 190, TO_DATE('1988-11-08', 'YYYY-MM-DD'));
INSERT INTO CLIENTE (id_usuario, puntos_fidelidad, fecha_nacimiento)
VALUES (8, 250, TO_DATE('2000-06-17', 'YYYY-MM-DD'));
INSERT INTO CLIENTE (id_usuario, puntos_fidelidad, fecha_nacimiento)
VALUES (9, 120, TO_DATE('1993-03-05', 'YYYY-MM-DD'));

-- 1.4 REPARTIDOR (5 registros — calificacion_prom coincide con AVG(RESENA_REPARTIDOR))
INSERT INTO REPARTIDOR (id_usuario, num_licencia, calificacion_prom, estado)
VALUES (10, 'LIC-CDMX-48291', 4.67, 'Disponible');
INSERT INTO REPARTIDOR (id_usuario, num_licencia, calificacion_prom, estado)
VALUES (11, 'LIC-CDMX-59104', 4.00, 'En entrega');
INSERT INTO REPARTIDOR (id_usuario, num_licencia, calificacion_prom, estado)
VALUES (12, 'LIC-GDL-77312', 5.00, 'Disponible');
INSERT INTO REPARTIDOR (id_usuario, num_licencia, calificacion_prom, estado)
VALUES (13, 'LIC-MTY-61088', 4.00, 'Disponible');
INSERT INTO REPARTIDOR (id_usuario, num_licencia, calificacion_prom, estado)
VALUES (14, 'LIC-CDMX-83420', 4.00, 'Inactivo');

-- 1.5 CUENTA_PAGO (6 registros — relación 1:1 con CLIENTE)
INSERT INTO CUENTA_PAGO (id_cliente, saldo_favor, metodo_predeterminado)
VALUES (4, 250.00, 'Tarjeta de crédito');
INSERT INTO CUENTA_PAGO (id_cliente, saldo_favor, metodo_predeterminado)
VALUES (5, 100.00, 'Tarjeta de débito');
INSERT INTO CUENTA_PAGO (id_cliente, saldo_favor, metodo_predeterminado)
VALUES (6, 420.50, 'Saldo a favor');
INSERT INTO CUENTA_PAGO (id_cliente, saldo_favor, metodo_predeterminado)
VALUES (7, 0.00, 'Efectivo');
INSERT INTO CUENTA_PAGO (id_cliente, saldo_favor, metodo_predeterminado)
VALUES (8, 150.00, 'Tarjeta de crédito');
INSERT INTO CUENTA_PAGO (id_cliente, saldo_favor, metodo_predeterminado)
VALUES (9, 75.00, 'Transferencia SPEI');

-- 1.6 DIRECCION (10 registros)
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (1, 4, 'Casa', 'Av. Álvaro Obregón 142, Col. Roma Norte', 'Ciudad de México');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (2, 4, 'Oficina', 'Paseo de la Reforma 296, Piso 8, Col. Juárez', 'Ciudad de México');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (3, 5, 'Casa', 'Calle Tamaulipas 85, Col. Hipódromo Condesa', 'Ciudad de México');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (4, 5, 'Estudio', 'Av. Insurgentes Sur 1210, Col. Del Valle', 'Ciudad de México');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (5, 6, 'Casa', 'Av. Chapultepec Sur 480, Col. Americana', 'Guadalajara');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (6, 6, 'Trabajo', 'Av. Providencia 2340, Col. Providencia', 'Guadalajara');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (7, 7, 'Casa', 'Calz. del Valle 310, Col. Del Valle', 'Monterrey');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (8, 8, 'Casa', 'Calle Orizaba 95, Col. Roma Norte', 'Ciudad de México');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (9, 8, 'Universidad', 'Av. Universidad 3000, Ciudad Universitaria', 'Ciudad de México');
INSERT INTO DIRECCION (id_direccion, id_cliente, alias, calle, ciudad)
VALUES (10, 9, 'Casa', 'Av. México 2798, Col. Vallarta Norte', 'Guadalajara');

-- 1.7 MARCA (4 registros — RFC único)
INSERT INTO MARCA (id_marca, nombre, tipo_cocina, rfc)
VALUES (1, 'Taquería El Fogón', 'Mexicana', 'TEF210315A11');
INSERT INTO MARCA (id_marca, nombre, tipo_cocina, rfc)
VALUES (2, 'Pizza Napoli MX', 'Italiana', 'PNM200822B22');
INSERT INTO MARCA (id_marca, nombre, tipo_cocina, rfc)
VALUES (3, 'Sushi Koi Express', 'Japonesa', 'SKE220510C33');
INSERT INTO MARCA (id_marca, nombre, tipo_cocina, rfc)
VALUES (4, 'Burger Barrio', 'Hamburguesas', 'BBR191104D44');

-- 1.8 SUCURSAL (6 registros)
INSERT INTO SUCURSAL (id_sucursal, id_marca, id_admin_responsable, direccion, ciudad)
VALUES (1, 1, 2, 'Av. Sonora 118, Col. Roma Norte', 'Ciudad de México');
INSERT INTO SUCURSAL (id_sucursal, id_marca, id_admin_responsable, direccion, ciudad)
VALUES (2, 1, 2, 'Av. Vallarta 1520, Col. Americana', 'Guadalajara');
INSERT INTO SUCURSAL (id_sucursal, id_marca, id_admin_responsable, direccion, ciudad)
VALUES (3, 2, 2, 'Calle Colima 204, Col. Roma Norte', 'Ciudad de México');
INSERT INTO SUCURSAL (id_sucursal, id_marca, id_admin_responsable, direccion, ciudad)
VALUES (4, 3, 1, 'Av. Manuel Acuña 2910, Col. Providencia', 'Guadalajara');
INSERT INTO SUCURSAL (id_sucursal, id_marca, id_admin_responsable, direccion, ciudad)
VALUES (5, 4, 2, 'Av. Vasconcelos 415, Col. Del Valle', 'Monterrey');
INSERT INTO SUCURSAL (id_sucursal, id_marca, id_admin_responsable, direccion, ciudad)
VALUES (6, 2, 1, 'Av. Insurgentes Sur 980, Col. Del Valle', 'Ciudad de México');

-- 1.9 HORARIO (42 registros — 7 días para cada una de las 6 sucursales)
-- Sucursal 1 (Taquería El Fogón CDMX)
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Lunes', '12:00', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Martes', '12:00', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Miércoles', '12:00', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Jueves', '12:00', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Viernes', '12:00', '01:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Sábado', '12:00', '01:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (1, 'Domingo', '12:00', '22:30');
-- Sucursal 2 (Taquería El Fogón GDL)
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Lunes', '13:00', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Martes', '13:00', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Miércoles', '13:00', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Jueves', '13:00', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Viernes', '13:00', '00:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Sábado', '13:00', '00:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (2, 'Domingo', '13:00', '22:00');
-- Sucursal 3 (Pizza Napoli Roma)
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Lunes', '13:00', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Martes', '13:00', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Miércoles', '13:00', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Jueves', '13:00', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Viernes', '13:00', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Sábado', '12:30', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (3, 'Domingo', '12:30', '22:00');
-- Sucursal 4 (Sushi Koi GDL)
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Lunes', '12:30', '22:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Martes', '12:30', '22:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Miércoles', '12:30', '22:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Jueves', '12:30', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Viernes', '12:30', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Sábado', '12:30', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (4, 'Domingo', '13:00', '21:30');
-- Sucursal 5 (Burger Barrio MTY)
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Lunes', '11:30', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Martes', '11:30', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Miércoles', '11:30', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Jueves', '11:30', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Viernes', '11:30', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Sábado', '11:30', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (5, 'Domingo', '12:00', '22:00');
-- Sucursal 6 (Pizza Napoli Del Valle)
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Lunes', '13:00', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Martes', '13:00', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Miércoles', '13:00', '22:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Jueves', '13:00', '23:00');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Viernes', '13:00', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Sábado', '12:30', '23:30');
INSERT INTO HORARIO (id_sucursal, dia_semana, hora_apertura, hora_cierre) VALUES (6, 'Domingo', '12:30', '22:00');

-- ============================================================================
-- 2. MÓDULO 2: CATÁLOGO Y MENÚ (6 tablas)
-- ============================================================================

-- 2.1 CATEGORIA (12 registros — primero 6 categorías raíz, luego 6 subcategorías)
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (1, 'Comida Mexicana', NULL);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (2, 'Comida Italiana', NULL);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (3, 'Comida Japonesa', NULL);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (4, 'Hamburguesas y Grill', NULL);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (5, 'Bebidas', NULL);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (6, 'Postres', NULL);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (7, 'Tacos', 1);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (8, 'Antojitos', 1);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (9, 'Pizzas Artesanales', 2);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (10, 'Rollos de Sushi', 3);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (11, 'Hamburguesas Clásicas', 4);
INSERT INTO CATEGORIA (id_categoria, nombre, id_categoria_padre) VALUES (12, 'Aguas Frescas', 5);

-- 2.2 PRODUCTO (16 registros — 4 por marca)
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (1, 1, 'Orden de 5 Tacos al Pastor', 'Tortilla de maíz recién hecha, carne al pastor, piña, cebolla y cilantro', 95.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (2, 1, 'Gringa de Pastor con Queso', 'Tortilla de harina rellena de carne al pastor y queso Oaxaca fundido', 85.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (3, 1, 'Volcán de Arrachera', 'Tostada al carbón con queso gratinado y arrachera marinada', 70.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (4, 1, 'Agua de Horchata 1L', 'Agua fresca artesanal de arroz con canela y vainilla', 45.00);

INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (5, 2, 'Pizza Margarita Clásica', 'Salsa de tomate San Marzano, mozzarella fresca y albahaca', 185.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (6, 2, 'Pizza Pepperoni Especial', 'Base crujiente, queso mozzarella y doble porción de pepperoni', 210.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (7, 2, 'Calzone Cuatro Quesos', 'Masa artesanal rellena de mozzarella, gorgonzola, parmesano y ricotta', 195.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (8, 2, 'Tiramisú Tradicional', 'Postre italiano con bizcocho en café espresso y crema mascarpone', 95.00);

INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (9, 3, 'Rollo California Especial', '10 piezas con surimi, pepino, aguacate y ajonjolí tostado', 145.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (10, 3, 'Rollo Camarón Tempura', '10 piezas crujientes con camarón tempura, queso crema y salsa anguila', 175.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (11, 3, 'Yakimeshi Mixto', 'Arroz frito japonés con pollo, res, verduras y salsa de soya', 135.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (12, 3, 'Té Verde Matcha Frío', 'Bebida refrescante de té verde matcha ligeramente endulzada', 55.00);

INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (13, 4, 'Hamburguesa Barrio Clásica', 'Carne angus 180g, queso cheddar, lechuga, jitomate y pan brioche', 155.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (14, 4, 'Hamburguesa BBQ Tocino', 'Carne angus 180g, tocino crujiente, aros de cebolla y salsa BBQ', 180.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (15, 4, 'Papas Gajo Sazonadas', 'Porción de 250g con especias de la casa y aderezo chipotle', 65.00);
INSERT INTO PRODUCTO (id_producto, id_marca, nombre, descripcion, precio_base)
VALUES (16, 4, 'Malteada de Chocolate', 'Helado artesanal de chocolate con leche entera y crema batida', 80.00);

-- 2.3 PRODUCTO_CATEGORIA (27 registros)
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (1, 1);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (1, 7);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (2, 1);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (2, 8);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (3, 1);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (3, 8);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (4, 5);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (4, 12);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (5, 2);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (5, 9);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (6, 2);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (6, 9);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (7, 2);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (8, 6);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (9, 3);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (9, 10);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (10, 3);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (10, 10);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (11, 3);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (12, 5);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (13, 4);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (13, 11);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (14, 4);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (14, 11);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (15, 4);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (16, 5);
INSERT INTO PRODUCTO_CATEGORIA (id_producto, id_categoria) VALUES (16, 6);

-- 2.4 INGREDIENTE (16 registros — 0 = No alérgeno, 1 = Alérgeno)
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (1, 'Carne de cerdo al pastor', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (2, 'Tortilla de maíz', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (3, 'Piña fresca', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (4, 'Queso (lácteos)', 1);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (5, 'Harina de trigo (gluten)', 1);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (6, 'Tomate San Marzano', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (7, 'Pepperoni curado', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (8, 'Aguacate Hass', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (9, 'Arroz japonés', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (10, 'Camarón', 1);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (11, 'Ajonjolí tostado', 1);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (12, 'Salsa de soya', 1);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (13, 'Huevo', 1);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (14, 'Carne de res angus', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (15, 'Tocino ahumado', 0);
INSERT INTO INGREDIENTE (id_ingrediente, nombre, es_alergeno) VALUES (16, 'Papa natural', 0);

-- 2.5 PRODUCTO_INGREDIENTE (38 registros)
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (1, 1, 180.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (1, 2, 5.00, 'pza');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (1, 3, 30.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (2, 1, 140.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (2, 4, 80.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (2, 5, 2.00, 'pza');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (3, 14, 110.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (3, 4, 60.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (3, 2, 1.00, 'pza');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (4, 9, 80.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (5, 5, 220.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (5, 6, 120.00, 'ml');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (5, 4, 150.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (6, 5, 220.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (6, 4, 160.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (6, 7, 90.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (7, 5, 240.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (7, 4, 210.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (8, 4, 100.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (8, 13, 1.00, 'pza');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (8, 5, 60.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (9, 9, 140.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (9, 8, 50.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (9, 11, 10.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (10, 9, 140.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (10, 10, 90.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (10, 4, 40.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (11, 9, 200.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (11, 12, 25.00, 'ml');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (11, 13, 1.00, 'pza');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (13, 14, 180.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (13, 4, 50.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (13, 5, 85.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (14, 14, 180.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (14, 15, 60.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (14, 5, 85.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (15, 16, 250.00, 'g');
INSERT INTO PRODUCTO_INGREDIENTE (id_producto, id_ingrediente, cantidad, unidad) VALUES (16, 4, 300.00, 'ml');

-- 2.6 SUCURSAL_PRODUCTO (24 registros — incluye stock bajo y 2 productos no disponibles)
-- Sucursal 1 (El Fogón CDMX)
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (1, 1, 95.00, 45, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (1, 2, 85.00, 30, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (1, 3, 75.00, 8, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (1, 4, 45.00, 25, 1);
-- Sucursal 2 (El Fogón GDL)
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (2, 1, 90.00, 50, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (2, 2, 80.00, 22, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (2, 3, 70.00, 0, 0);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (2, 4, 42.00, 35, 1);
-- Sucursal 3 (Pizza Napoli Roma)
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (3, 5, 185.00, 20, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (3, 6, 210.00, 25, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (3, 7, 195.00, 12, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (3, 8, 95.00, 6, 1);
-- Sucursal 4 (Sushi Koi GDL)
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (4, 9, 145.00, 30, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (4, 10, 175.00, 18, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (4, 11, 135.00, 24, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (4, 12, 55.00, 40, 1);
-- Sucursal 5 (Burger Barrio MTY)
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (5, 13, 155.00, 35, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (5, 14, 180.00, 28, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (5, 15, 65.00, 50, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (5, 16, 80.00, 5, 1);
-- Sucursal 6 (Pizza Napoli Del Valle)
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (6, 5, 190.00, 15, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (6, 6, 215.00, 18, 1);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (6, 7, 200.00, 0, 0);
INSERT INTO SUCURSAL_PRODUCTO (id_sucursal, id_producto, precio_sucursal, stock, disponible) VALUES (6, 8, 95.00, 14, 1);

-- ============================================================================
-- 3. MÓDULO 3 (FLOTA) Y MÓDULO 4 (CATÁLOGOS BASE DE PAGOS Y PROMOCIONES)
-- ============================================================================

-- 3.1 VEHICULO (6 registros — placa única)
INSERT INTO VEHICULO (id_vehiculo, id_sucursal, placa, capacidad, activo) VALUES (1, 1, 'CDMX-M101', 25.00, 1);
INSERT INTO VEHICULO (id_vehiculo, id_sucursal, placa, capacidad, activo) VALUES (2, 3, 'CDMX-M202', 30.00, 1);
INSERT INTO VEHICULO (id_vehiculo, id_sucursal, placa, capacidad, activo) VALUES (3, 2, 'GDL-M303', 25.00, 1);
INSERT INTO VEHICULO (id_vehiculo, id_sucursal, placa, capacidad, activo) VALUES (4, 5, 'MTY-M404', 35.00, 1);
INSERT INTO VEHICULO (id_vehiculo, id_sucursal, placa, capacidad, activo) VALUES (5, 6, 'CDMX-M505', 20.00, 1);
INSERT INTO VEHICULO (id_vehiculo, id_sucursal, placa, capacidad, activo) VALUES (6, 4, 'GDL-M606', 25.00, 0);

-- 3.2 ASIGNACION_VEHICULO (7 registros — asignaciones históricas y vigentes)
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (10, 5, TO_DATE('2026-01-01', 'YYYY-MM-DD'), TO_DATE('2026-06-30', 'YYYY-MM-DD'));
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (10, 1, TO_DATE('2026-07-01', 'YYYY-MM-DD'), NULL);
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (11, 2, TO_DATE('2026-05-01', 'YYYY-MM-DD'), NULL);
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (12, 6, TO_DATE('2026-02-01', 'YYYY-MM-DD'), TO_DATE('2026-08-31', 'YYYY-MM-DD'));
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (12, 3, TO_DATE('2026-09-01', 'YYYY-MM-DD'), NULL);
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (13, 4, TO_DATE('2026-06-15', 'YYYY-MM-DD'), NULL);
INSERT INTO ASIGNACION_VEHICULO (id_repartidor, id_vehiculo, fecha_inicio, fecha_fin)
VALUES (14, 5, TO_DATE('2026-07-15', 'YYYY-MM-DD'), TO_DATE('2026-12-01', 'YYYY-MM-DD'));

-- 4.1 METODO_PAGO (5 registros)
INSERT INTO METODO_PAGO (id_metodo, nombre) VALUES (1, 'Tarjeta de crédito');
INSERT INTO METODO_PAGO (id_metodo, nombre) VALUES (2, 'Tarjeta de débito');
INSERT INTO METODO_PAGO (id_metodo, nombre) VALUES (3, 'Efectivo');
INSERT INTO METODO_PAGO (id_metodo, nombre) VALUES (4, 'Saldo a favor');
INSERT INTO METODO_PAGO (id_metodo, nombre) VALUES (5, 'Transferencia SPEI');

-- 4.2 PROMOCION (5 registros — código único; incluye 4 vigentes y 1 vencida)
INSERT INTO PROMOCION (id_promocion, codigo, tipo_descuento, valor_descuento, vigencia_inicio, vigencia_fin)
VALUES (1, 'BIENVENIDA20', 'Porcentaje', 20.00, TO_DATE('2026-01-01', 'YYYY-MM-DD'), TO_DATE('2027-12-31', 'YYYY-MM-DD'));
INSERT INTO PROMOCION (id_promocion, codigo, tipo_descuento, valor_descuento, vigencia_inicio, vigencia_fin)
VALUES (2, 'ENVIOGRATIS', 'Envío gratis', 0.00, TO_DATE('2026-06-01', 'YYYY-MM-DD'), TO_DATE('2027-06-30', 'YYYY-MM-DD'));
INSERT INTO PROMOCION (id_promocion, codigo, tipo_descuento, valor_descuento, vigencia_inicio, vigencia_fin)
VALUES (3, 'MENOS50', 'Monto fijo', 50.00, TO_DATE('2026-09-01', 'YYYY-MM-DD'), TO_DATE('2027-03-31', 'YYYY-MM-DD'));
INSERT INTO PROMOCION (id_promocion, codigo, tipo_descuento, valor_descuento, vigencia_inicio, vigencia_fin)
VALUES (4, 'TACOS15', 'Porcentaje', 15.00, TO_DATE('2026-10-01', 'YYYY-MM-DD'), TO_DATE('2027-01-31', 'YYYY-MM-DD'));
INSERT INTO PROMOCION (id_promocion, codigo, tipo_descuento, valor_descuento, vigencia_inicio, vigencia_fin)
VALUES (5, 'VERANO2026', 'Monto fijo', 40.00, TO_DATE('2026-06-01', 'YYYY-MM-DD'), TO_DATE('2026-08-31', 'YYYY-MM-DD'));

-- 4.3 PROMOCION_CATEGORIA (6 registros)
INSERT INTO PROMOCION_CATEGORIA (id_promocion, id_categoria) VALUES (1, 1);
INSERT INTO PROMOCION_CATEGORIA (id_promocion, id_categoria) VALUES (1, 2);
INSERT INTO PROMOCION_CATEGORIA (id_promocion, id_categoria) VALUES (2, 3);
INSERT INTO PROMOCION_CATEGORIA (id_promocion, id_categoria) VALUES (3, 4);
INSERT INTO PROMOCION_CATEGORIA (id_promocion, id_categoria) VALUES (4, 7);
INSERT INTO PROMOCION_CATEGORIA (id_promocion, id_categoria) VALUES (5, 5);

-- 4.4 PROMOCION_MARCA (6 registros)
INSERT INTO PROMOCION_MARCA (id_promocion, id_marca) VALUES (1, 1);
INSERT INTO PROMOCION_MARCA (id_promocion, id_marca) VALUES (2, 2);
INSERT INTO PROMOCION_MARCA (id_promocion, id_marca) VALUES (2, 3);
INSERT INTO PROMOCION_MARCA (id_promocion, id_marca) VALUES (3, 2);
INSERT INTO PROMOCION_MARCA (id_promocion, id_marca) VALUES (3, 4);
INSERT INTO PROMOCION_MARCA (id_promocion, id_marca) VALUES (4, 1);

-- 4.5 PROMOCION_PRODUCTO (5 registros)
INSERT INTO PROMOCION_PRODUCTO (id_promocion, id_producto) VALUES (4, 1);
INSERT INTO PROMOCION_PRODUCTO (id_promocion, id_producto) VALUES (4, 2);
INSERT INTO PROMOCION_PRODUCTO (id_promocion, id_producto) VALUES (3, 6);
INSERT INTO PROMOCION_PRODUCTO (id_promocion, id_producto) VALUES (3, 14);
INSERT INTO PROMOCION_PRODUCTO (id_promocion, id_producto) VALUES (5, 4);

-- ============================================================================
-- 4. MÓDULO 3: PEDIDOS, DETALLES, HISTORIAL Y ENTREGAS (4 tablas)
-- ============================================================================

-- 3.3 PEDIDO (12 registros — total = subtotal + costo_envio - descuentos)
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (1, 4, 1, 1, 'Domicilio', TO_TIMESTAMP('2026-11-10 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), 35.00, 234.75);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (2, 5, 3, 3, 'Domicilio', TO_TIMESTAMP('2026-11-12 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 40.00, 390.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (3, 6, 4, 5, 'Domicilio', TO_TIMESTAMP('2026-11-14 14:10:00', 'YYYY-MM-DD HH24:MI:SS'), 30.00, 575.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (4, 7, 5, 7, 'Domicilio', TO_TIMESTAMP('2026-11-16 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), 45.00, 565.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (5, 8, 1, 8, 'Domicilio', TO_TIMESTAMP('2026-11-18 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 35.00, 399.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (6, 9, 2, 10, 'Domicilio', TO_TIMESTAMP('2026-11-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 30.00, 252.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (7, 7, 5, 7, 'Domicilio', TO_TIMESTAMP('2026-11-24 13:40:00', 'YYYY-MM-DD HH24:MI:SS'), 45.00, 420.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (8, 4, 6, 2, 'Domicilio', TO_TIMESTAMP('2026-11-28 18:45:00', 'YYYY-MM-DD HH24:MI:SS'), 40.00, 445.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (9, 5, 1, 4, 'Domicilio', TO_TIMESTAMP('2026-12-03 14:20:00', 'YYYY-MM-DD HH24:MI:SS'), 35.00, 350.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (10, 8, 3, 9, 'Domicilio', TO_TIMESTAMP('2026-12-11 19:15:00', 'YYYY-MM-DD HH24:MI:SS'), 40.00, 290.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (11, 6, 4, 6, 'Recoger en sucursal', TO_TIMESTAMP('2026-12-11 20:05:00', 'YYYY-MM-DD HH24:MI:SS'), 0.00, 325.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_sucursal, id_direccion, tipo, fecha_hora, costo_envio, total)
VALUES (12, 9, 2, 10, 'Domicilio', TO_TIMESTAMP('2026-12-05 18:10:00', 'YYYY-MM-DD HH24:MI:SS'), 30.00, 190.00);

-- 3.4 DETALLE_PEDIDO (25 registros)
-- Pedido 1 (subtotal 235.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (1, 1, 1, 2, 95.00, 'Con piña y salsa verde aparte');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (1, 2, 4, 1, 45.00, 'Con poco hielo');
-- Pedido 2 (subtotal 400.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (2, 1, 6, 1, 210.00, 'Bien dorada y orilla delgada');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (2, 2, 8, 2, 95.00, 'Incluir cucharitas');
-- Pedido 3 (subtotal 575.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (3, 1, 9, 2, 145.00, 'Salsa de soya baja en sodio');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (3, 2, 10, 1, 175.00, 'Extra salsa anguila');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (3, 3, 12, 2, 55.00, NULL);
-- Pedido 4 (subtotal 520.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (4, 1, 13, 2, 155.00, 'Término tres cuartos, sin cebolla');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (4, 2, 15, 2, 65.00, 'Extra aderezo chipotle');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (4, 3, 16, 1, 80.00, 'Sin crema batida');
-- Pedido 5 (subtotal 455.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (5, 1, 1, 3, 95.00, 'Todo con cilantro y cebolla');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (5, 2, 2, 2, 85.00, 'Bien doradas');
-- Pedido 6 (subtotal 222.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (6, 1, 1, 2, 90.00, 'Sin cebolla');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (6, 2, 4, 1, 42.00, NULL);
-- Pedido 7 (subtotal 425.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (7, 1, 14, 2, 180.00, 'Salsa BBQ aparte');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (7, 2, 15, 1, 65.00, NULL);
-- Pedido 8 (subtotal 405.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (8, 1, 5, 1, 190.00, 'Extra albahaca');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (8, 2, 6, 1, 215.00, 'Cortada en 8 rebanadas');
-- Pedido 9 (subtotal 315.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (9, 1, 3, 3, 75.00, 'Incluir salsa habanera');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (9, 2, 4, 2, 45.00, NULL);
-- Pedido 10 (subtotal 290.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (10, 1, 7, 1, 195.00, 'Salsa marinara extra');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (10, 2, 8, 1, 95.00, NULL);
-- Pedido 11 (subtotal 325.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (11, 1, 11, 2, 135.00, 'Sin calabaza');
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (11, 2, 12, 1, 55.00, 'Sin azúcar añadida');
-- Pedido 12 (subtotal 160.00)
INSERT INTO DETALLE_PEDIDO (id_pedido, num_linea, id_producto, cantidad, precio_unitario, notas)
VALUES (12, 1, 2, 2, 80.00, 'Cancelado por el cliente');

-- 3.5 HISTORIAL_ESTADO (43 registros — ciclo cronológico de cada pedido)
-- Pedido 1 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (1, TO_TIMESTAMP('2026-11-10 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (1, TO_TIMESTAMP('2026-11-10 13:18:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (1, TO_TIMESTAMP('2026-11-10 13:32:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (1, TO_TIMESTAMP('2026-11-10 13:48:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 2 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (2, TO_TIMESTAMP('2026-11-12 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (2, TO_TIMESTAMP('2026-11-12 20:05:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (2, TO_TIMESTAMP('2026-11-12 20:25:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (2, TO_TIMESTAMP('2026-11-12 20:49:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 3 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (3, TO_TIMESTAMP('2026-11-14 14:10:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (3, TO_TIMESTAMP('2026-11-14 14:14:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (3, TO_TIMESTAMP('2026-11-14 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (3, TO_TIMESTAMP('2026-11-14 14:46:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 4 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (4, TO_TIMESTAMP('2026-11-16 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (4, TO_TIMESTAMP('2026-11-16 19:36:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (4, TO_TIMESTAMP('2026-11-16 19:52:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (4, TO_TIMESTAMP('2026-11-16 20:26:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 5 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (5, TO_TIMESTAMP('2026-11-18 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (5, TO_TIMESTAMP('2026-11-18 21:04:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (5, TO_TIMESTAMP('2026-11-18 21:18:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (5, TO_TIMESTAMP('2026-11-18 21:33:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 6 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (6, TO_TIMESTAMP('2026-11-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (6, TO_TIMESTAMP('2026-11-20 15:04:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (6, TO_TIMESTAMP('2026-11-20 15:16:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (6, TO_TIMESTAMP('2026-11-20 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 7 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (7, TO_TIMESTAMP('2026-11-24 13:40:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (7, TO_TIMESTAMP('2026-11-24 13:44:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (7, TO_TIMESTAMP('2026-11-24 13:58:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (7, TO_TIMESTAMP('2026-11-24 14:18:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 8 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (8, TO_TIMESTAMP('2026-11-28 18:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (8, TO_TIMESTAMP('2026-11-28 18:50:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (8, TO_TIMESTAMP('2026-11-28 19:10:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (8, TO_TIMESTAMP('2026-11-28 19:35:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 9 (Entregado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (9, TO_TIMESTAMP('2026-12-03 14:20:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (9, TO_TIMESTAMP('2026-12-03 14:24:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (9, TO_TIMESTAMP('2026-12-03 14:38:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (9, TO_TIMESTAMP('2026-12-03 14:59:00', 'YYYY-MM-DD HH24:MI:SS'), 'Entregado');
-- Pedido 10 (En camino)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (10, TO_TIMESTAMP('2026-12-11 19:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (10, TO_TIMESTAMP('2026-12-11 19:21:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (10, TO_TIMESTAMP('2026-12-11 19:40:00', 'YYYY-MM-DD HH24:MI:SS'), 'En camino');
-- Pedido 11 (En preparación — Recoger en sucursal)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (11, TO_TIMESTAMP('2026-12-11 20:05:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (11, TO_TIMESTAMP('2026-12-11 20:10:00', 'YYYY-MM-DD HH24:MI:SS'), 'En preparación');
-- Pedido 12 (Cancelado)
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (12, TO_TIMESTAMP('2026-12-05 18:10:00', 'YYYY-MM-DD HH24:MI:SS'), 'Creado');
INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado) VALUES (12, TO_TIMESTAMP('2026-12-05 18:14:00', 'YYYY-MM-DD HH24:MI:SS'), 'Cancelado');

-- 3.6 ENTREGA (10 registros — pedidos a domicilio despachados; pedido 10 aún en ruta)
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (1, 10, TO_TIMESTAMP('2026-11-10 13:32:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-10 13:48:00', 'YYYY-MM-DD HH24:MI:SS'), 3.40);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (2, 11, TO_TIMESTAMP('2026-11-12 20:25:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-12 20:49:00', 'YYYY-MM-DD HH24:MI:SS'), 4.80);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (3, 12, TO_TIMESTAMP('2026-11-14 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-14 14:46:00', 'YYYY-MM-DD HH24:MI:SS'), 2.90);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (4, 13, TO_TIMESTAMP('2026-11-16 19:52:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-16 20:26:00', 'YYYY-MM-DD HH24:MI:SS'), 6.50);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (5, 10, TO_TIMESTAMP('2026-11-18 21:18:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-18 21:33:00', 'YYYY-MM-DD HH24:MI:SS'), 2.60);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (6, 12, TO_TIMESTAMP('2026-11-20 15:16:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-20 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), 3.10);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (7, 13, TO_TIMESTAMP('2026-11-24 13:58:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-24 14:18:00', 'YYYY-MM-DD HH24:MI:SS'), 4.20);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (8, 14, TO_TIMESTAMP('2026-11-28 19:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-11-28 19:35:00', 'YYYY-MM-DD HH24:MI:SS'), 5.10);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (9, 10, TO_TIMESTAMP('2026-12-03 14:38:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-12-03 14:59:00', 'YYYY-MM-DD HH24:MI:SS'), 4.00);
INSERT INTO ENTREGA (id_pedido, id_repartidor, hora_salida, hora_llegada, distancia_km)
VALUES (10, 11, TO_TIMESTAMP('2026-12-11 19:40:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, 5.80);

-- ============================================================================
-- 5. MÓDULO 4 (TRANSACCIONES): PROMOCIONES APLICADAS, PAGOS Y PROPINAS
-- ============================================================================

-- 4.6 PEDIDO_PROMOCION (6 registros — todos con promociones vigentes en la fecha del pedido)
INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado) VALUES (1, 4, 35.25);
INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado) VALUES (2, 3, 50.00);
INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado) VALUES (3, 2, 30.00);
INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado) VALUES (5, 1, 91.00);
INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado) VALUES (7, 3, 50.00);
INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado) VALUES (10, 2, 40.00);

-- 4.7 PAGO (13 registros — incluye pago dividido en pedido 3, pendiente en 11 y reembolsado en 12)
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (1, 1, 1, 234.75, TO_TIMESTAMP('2026-11-10 13:15:30', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (2, 2, 2, 390.00, TO_TIMESTAMP('2026-11-12 20:00:45', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (3, 3, 4, 200.00, TO_TIMESTAMP('2026-11-14 14:10:15', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (4, 3, 1, 375.00, TO_TIMESTAMP('2026-11-14 14:10:40', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (5, 4, 3, 565.00, TO_TIMESTAMP('2026-11-16 20:26:30', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (6, 5, 1, 399.00, TO_TIMESTAMP('2026-11-18 21:00:30', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (7, 6, 5, 252.00, TO_TIMESTAMP('2026-11-20 15:01:00', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (8, 7, 2, 420.00, TO_TIMESTAMP('2026-11-24 13:40:20', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (9, 8, 1, 445.00, TO_TIMESTAMP('2026-11-28 18:45:40', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (10, 9, 2, 350.00, TO_TIMESTAMP('2026-12-03 14:20:30', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (11, 10, 1, 290.00, TO_TIMESTAMP('2026-12-11 19:15:30', 'YYYY-MM-DD HH24:MI:SS'), 'Aprobado');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (12, 11, 4, 325.00, TO_TIMESTAMP('2026-12-11 20:05:20', 'YYYY-MM-DD HH24:MI:SS'), 'Pendiente');
INSERT INTO PAGO (id_pago, id_pedido, id_metodo, monto, fecha, estado)
VALUES (13, 12, 5, 190.00, TO_TIMESTAMP('2026-12-05 18:10:40', 'YYYY-MM-DD HH24:MI:SS'), 'Reembolsado');

-- 4.8 PROPINA (9 registros — coincide con el repartidor asignado en ENTREGA)
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (1, 1, 10, 25.00, TO_TIMESTAMP('2026-11-10 13:50:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (2, 2, 11, 35.00, TO_TIMESTAMP('2026-11-12 20:52:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (3, 3, 12, 50.00, TO_TIMESTAMP('2026-11-14 14:48:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (4, 4, 13, 20.00, TO_TIMESTAMP('2026-11-16 20:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (5, 5, 10, 40.00, TO_TIMESTAMP('2026-11-18 21:35:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (6, 6, 12, 25.00, TO_TIMESTAMP('2026-11-20 15:32:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (7, 7, 13, 35.00, TO_TIMESTAMP('2026-11-24 14:20:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (8, 8, 14, 30.00, TO_TIMESTAMP('2026-11-28 19:38:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO PROPINA (id_propina, id_pedido, id_repartidor, monto, fecha)
VALUES (9, 9, 10, 30.00, TO_TIMESTAMP('2026-12-03 15:02:00', 'YYYY-MM-DD HH24:MI:SS'));

-- ============================================================================
-- 6. MÓDULO 5: RESEÑAS Y SOPORTE (5 tablas)
-- ============================================================================

-- 5.1 RESENA_PRODUCTO (10 registros — productos efectivamente comprados en cada pedido)
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (1, 1, 1, 5, 'Excelente sazón al pastor y tortillas calientitas.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (2, 1, 4, 4, 'Muy rica el agua de horchata, ligeramente dulce.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (3, 2, 6, 5, 'La pizza de pepperoni llegó crujiente y bien servida.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (4, 2, 8, 5, 'Tiramisú espectacular, textura perfecta.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (5, 3, 9, 5, 'Ingredientes muy frescos y buena presentación.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (6, 3, 10, 5, 'El camarón tempura estaba crocante y delicioso.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (7, 4, 13, 4, 'Buen sabor de carne angus, las papas se enfriaron un poco.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (8, 5, 1, 5, 'Los mejores tacos al pastor de la colonia Roma.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (9, 7, 14, 5, 'Tocino crujiente y salsa BBQ en su punto.');
INSERT INTO RESENA_PRODUCTO (id_resena, id_pedido, id_producto, calificacion, comentario)
VALUES (10, 8, 5, 4, 'Buen sabor tradicional, aunque llegó ligeramente tibia.');

-- 5.2 RESENA_REPARTIDOR (9 registros — promedios exactos en REPARTIDOR.calificacion_prom)
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (1, 1, 10, 5, 'Muy rápido y amable al entregar.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (2, 2, 11, 4, 'Buen trato y caja intacta.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (3, 3, 12, 5, 'Entrega puntual y bolsa térmica impecable.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (4, 4, 13, 3, 'Tardó más de lo estimado aunque avisó por mensaje.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (5, 5, 10, 5, 'Excelente servicio nocturno, llegó en 15 minutos.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (6, 6, 12, 5, 'Súper cordial y entrega antes de tiempo.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (7, 7, 13, 5, 'Esta vez la entrega fue rapidísima y muy cuidada.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (8, 8, 14, 4, 'Amable, hubo tráfico pesado en la zona.');
INSERT INTO RESENA_REPARTIDOR (id_resena, id_pedido, id_repartidor, calificacion, comentario)
VALUES (9, 9, 10, 4, 'Buena entrega, todo bien empacado.');

-- 5.3 RESENA_SUCURSAL (8 registros)
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (1, 1, 1, 5, 'Empaque seguro y preparación muy rápida.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (2, 2, 3, 5, 'Respetaron todas las notas del pedido.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (3, 3, 4, 5, 'Presentación impecable y envío muy bien sellado.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (4, 4, 5, 4, 'Buena calidad, pero demoraron en entregar al repartidor.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (5, 5, 1, 5, 'Siempre consistentes incluso en horario nocturno.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (6, 6, 2, 4, 'Muy buen sabor y porciones generosas.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (7, 8, 6, 3, 'Faltó sellar mejor la caja para conservar el calor.');
INSERT INTO RESENA_SUCURSAL (id_resena, id_pedido, id_sucursal, calificacion, comentario)
VALUES (8, 9, 1, 4, 'Todo muy rico, solo olvidaron la salsa habanera.');

-- 5.4 TICKET_SOPORTE (5 registros)
INSERT INTO TICKET_SOPORTE (id_ticket, id_pedido, id_admin_atiende, asunto, estado, fecha_apertura)
VALUES (1, 4, 3, 'Retraso mayor a 30 minutos en entrega', 'Resuelto', TO_TIMESTAMP('2026-11-16 20:35:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO TICKET_SOPORTE (id_ticket, id_pedido, id_admin_atiende, asunto, estado, fecha_apertura)
VALUES (2, 8, 3, 'Pizza llegó tibia por tráfico intenso', 'Cerrado', TO_TIMESTAMP('2026-11-28 19:45:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO TICKET_SOPORTE (id_ticket, id_pedido, id_admin_atiende, asunto, estado, fecha_apertura)
VALUES (3, 12, 3, 'Seguimiento a reembolso SPEI por cancelación', 'En proceso', TO_TIMESTAMP('2026-12-05 18:30:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO TICKET_SOPORTE (id_ticket, id_pedido, id_admin_atiende, asunto, estado, fecha_apertura)
VALUES (4, 9, 3, 'Faltó salsa habanera solicitada en notas', 'Abierto', TO_TIMESTAMP('2026-12-03 15:10:00', 'YYYY-MM-DD HH24:MI:SS'));
INSERT INTO TICKET_SOPORTE (id_ticket, id_pedido, id_admin_atiende, asunto, estado, fecha_apertura)
VALUES (5, 10, 2, 'Actualización de referencia de entrega en curso', 'En proceso', TO_TIMESTAMP('2026-12-11 19:42:00', 'YYYY-MM-DD HH24:MI:SS'));

-- 5.5 ESCALAMIENTO (3 registros)
INSERT INTO ESCALAMIENTO (id_escalamiento, id_ticket, id_admin_destino, fecha, motivo)
VALUES (1, 1, 2, TO_TIMESTAMP('2026-11-16 20:50:00', 'YYYY-MM-DD HH24:MI:SS'), 'Revisar cuello de botella en cocina de Sucursal 5 Monterrey');
INSERT INTO ESCALAMIENTO (id_escalamiento, id_ticket, id_admin_destino, fecha, motivo)
VALUES (2, 3, 1, TO_TIMESTAMP('2026-12-05 19:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'Requiere autorización de administrador global para reembolso SPEI');
INSERT INTO ESCALAMIENTO (id_escalamiento, id_ticket, id_admin_destino, fecha, motivo)
VALUES (3, 5, 1, TO_TIMESTAMP('2026-12-11 19:46:00', 'YYYY-MM-DD HH24:MI:SS'), 'Coordinación prioritaria de ruta con repartidor en tránsito');

COMMIT;
