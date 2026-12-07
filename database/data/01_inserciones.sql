-- =============================================================================
-- 8. INSERCIONES - Datos de ejemplo del sistema Rent-Car
-- Autor: Daniel Acosta (100727738)
-- Fuente de datos: docs/datos_ejemplo_rentcar.xlsx (María Santos - 100105248)
-- Ejecutar como: RENTCAR, después de create_all.sql
-- Se insertan los IDs de forma explícita para que las claves foráneas coincidan
-- con el Excel; al final se ajustan las columnas IDENTITY para que los próximos
-- INSERT sin ID continúen desde el valor más alto.
-- =============================================================================

SET DEFINE OFF

-- Para volver a cargar los datos desde cero, descomentar este bloque:
/*
DELETE FROM mantenimientos;
DELETE FROM alquiler_seguro;
DELETE FROM multas;
DELETE FROM devoluciones;
DELETE FROM pagos;
DELETE FROM alquileres;
DELETE FROM reservas;
DELETE FROM vehiculos;
DELETE FROM empleados;
DELETE FROM proveedores_mantenimiento;
DELETE FROM seguros;
DELETE FROM categorias_vehiculo;
DELETE FROM clientes;
DELETE FROM sucursales;
DELETE FROM metodos_pago;
COMMIT;
*/

-- 1. METODOS_PAGO (5 filas) - Catálogo de formas de pago (activo: 1 = sí, 0 = no)
INSERT INTO metodos_pago (id_metodo_pago, nombre, descripcion, activo)
VALUES (1, 'Efectivo', 'Pago en efectivo en la sucursal', 1);
INSERT INTO metodos_pago (id_metodo_pago, nombre, descripcion, activo)
VALUES (2, 'Tarjeta de crédito', 'Visa, Mastercard o American Express', 1);
INSERT INTO metodos_pago (id_metodo_pago, nombre, descripcion, activo)
VALUES (3, 'Tarjeta de débito', 'Tarjetas de débito de bancos locales', 1);
INSERT INTO metodos_pago (id_metodo_pago, nombre, descripcion, activo)
VALUES (4, 'Transferencia bancaria', 'Transferencia a la cuenta de la empresa', 1);
INSERT INTO metodos_pago (id_metodo_pago, nombre, descripcion, activo)
VALUES (5, 'Cheque', 'Cheque certificado (ya no se acepta)', 0);

-- 2. SUCURSALES (5 filas) - Oficinas de la empresa
INSERT INTO sucursales (id_sucursal, nombre, direccion, ciudad, telefono)
VALUES (1, 'Caribe Rent Car Santo Domingo Centro', 'Av. 27 de Febrero #210, Ensanche Naco', 'Santo Domingo', '809-555-0101');
INSERT INTO sucursales (id_sucursal, nombre, direccion, ciudad, telefono)
VALUES (2, 'Caribe Rent Car Aeropuerto Las Américas', 'Autopista Las Américas Km 25, Terminal 1', 'Santo Domingo Este', '809-555-0102');
INSERT INTO sucursales (id_sucursal, nombre, direccion, ciudad, telefono)
VALUES (3, 'Caribe Rent Car Santiago', 'Av. Juan Pablo Duarte #85', 'Santiago', '809-555-0103');
INSERT INTO sucursales (id_sucursal, nombre, direccion, ciudad, telefono)
VALUES (4, 'Caribe Rent Car Punta Cana', 'Av. Barceló, Plaza Bávaro Local 12', 'Punta Cana', '809-555-0104');
INSERT INTO sucursales (id_sucursal, nombre, direccion, ciudad, telefono)
VALUES (5, 'Caribe Rent Car La Romana', 'Calle Duarte #40', 'La Romana', '809-555-0105');

-- 3. CLIENTES (15 filas) - Clientes registrados
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (1, 'Juan', 'Pérez', '001-1242479-1', 'LIC-2026037', '829-555-2001', 'juan.perez@example.com', 'Calle Las Flores #12, Los Prados, Santo Domingo');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (2, 'María', 'Rodríguez', '001-1250398-2', 'LIC-2026074', '849-555-2002', 'maria.rodriguez@example.com', 'Av. Bolívar #301, Gazcue, Santo Domingo');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (3, 'José', 'Martínez', '402-1258317-3', 'LIC-2026111', '809-555-2003', 'jose.martinez@example.com', 'Calle 5 #8, Los Jardines, Santiago');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (4, 'Ana', 'García', '001-1266236-4', 'LIC-2026148', '829-555-2004', 'ana.garcia@example.com', 'Calle El Sol #44, Santiago');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (5, 'Luis', 'Fernández', '001-1274155-5', 'LIC-2026185', '849-555-2005', 'luis.fernandez@example.com', 'Av. Venezuela #19, Santo Domingo Este');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (6, 'Carmen', 'Gómez', '402-1282074-6', 'LIC-2026222', '809-555-2006', 'carmen.gomez@example.com', 'Calle Duarte #77, San Francisco de Macorís');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (7, 'Pedro', 'Sánchez', '001-1289993-7', 'LIC-2026259', '829-555-2007', 'pedro.sanchez@example.com', 'Av. Núñez de Cáceres #210, Santo Domingo');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (8, 'Rosa', 'Díaz', '001-1297912-8', 'LIC-2026296', '849-555-2008', 'rosa.diaz@example.com', 'Calle Principal #3, Bávaro, Punta Cana');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (9, 'Miguel', 'Hernández', '402-1305831-9', 'LIC-2026333', '809-555-2009', 'miguel.hernandez@example.com', 'Calle Santa Rosa #56, La Romana');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (10, 'Laura', 'Torres', '001-1313750-0', 'LIC-2026370', '829-555-2010', 'laura.torres@example.com', 'Av. Charles de Gaulle #90, Santo Domingo Este');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (11, 'Daniel', 'Ramírez', '001-1321669-1', 'LIC-2026407', '849-555-2011', 'daniel.ramirez@example.com', 'Calle Isabel la Católica #15, Zona Colonial');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (12, 'Sofía', 'Cruz', '402-1329588-2', 'LIC-2026444', '809-555-2012', 'sofia.cruz@example.com', 'Av. Alemania #7, Punta Cana');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (13, 'Javier', 'Morales', '001-1337507-3', 'LIC-2026481', '829-555-2013', 'javier.morales@example.com', 'Calle 16 de Agosto #23, Santiago');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (14, 'Paola', 'Jiménez', '001-1345426-4', 'LIC-2026518', '849-555-2014', 'paola.jimenez@example.com', 'Av. Independencia #620, Santo Domingo');
INSERT INTO clientes (id_cliente, nombre, apellido, documento_identidad, licencia_conducir, telefono, correo, direccion)
VALUES (15, 'Andrés', 'Peña', '402-1353345-5', 'LIC-2026555', '809-555-2015', 'andres.pena@example.com', 'Calle Restauración #11, La Romana');

-- 4. CATEGORIAS_VEHICULO (5 filas) - Categorías con su tarifa diaria (RD$)
INSERT INTO categorias_vehiculo (id_categoria, nombre, descripcion, tarifa_diaria)
VALUES (1, 'Económico', 'Vehículos compactos de bajo consumo', 1800.00);
INSERT INTO categorias_vehiculo (id_categoria, nombre, descripcion, tarifa_diaria)
VALUES (2, 'Sedán', 'Sedanes medianos para 5 pasajeros', 2500.00);
INSERT INTO categorias_vehiculo (id_categoria, nombre, descripcion, tarifa_diaria)
VALUES (3, 'SUV', 'Vehículos utilitarios deportivos', 3800.00);
INSERT INTO categorias_vehiculo (id_categoria, nombre, descripcion, tarifa_diaria)
VALUES (4, 'Camioneta', 'Camionetas doble cabina 4x4', 4500.00);
INSERT INTO categorias_vehiculo (id_categoria, nombre, descripcion, tarifa_diaria)
VALUES (5, 'Lujo', 'Vehículos premium de alta gama', 7000.00);

-- 5. SEGUROS (4 filas) - Seguros opcionales (RD$)
INSERT INTO seguros (id_seguro, nombre, descripcion, costo_diario, cobertura_maxima)
VALUES (1, 'Básico', 'Responsabilidad civil obligatoria frente a terceros', 300.00, 500000.00);
INSERT INTO seguros (id_seguro, nombre, descripcion, costo_diario, cobertura_maxima)
VALUES (2, 'Colisión', 'Cubre daños al vehículo por choque o vuelco', 550.00, 1500000.00);
INSERT INTO seguros (id_seguro, nombre, descripcion, costo_diario, cobertura_maxima)
VALUES (3, 'Todo riesgo', 'Cobertura total: colisión, robo, incendio y terceros', 900.00, 3000000.00);
INSERT INTO seguros (id_seguro, nombre, descripcion, costo_diario, cobertura_maxima)
VALUES (4, 'Asistencia en carretera', 'Grúa, cambio de goma y auxilio mecánico 24/7', 200.00, 100000.00);

-- 6. PROVEEDORES_MANTENIMIENTO (5 filas) - Talleres externos
INSERT INTO proveedores_mantenimiento (id_proveedor, nombre, telefono, direccion, especialidad)
VALUES (1, 'Taller Mecánico Rodríguez', '809-555-0201', 'Av. Máximo Gómez #120, Santo Domingo', 'Mecánica general');
INSERT INTO proveedores_mantenimiento (id_proveedor, nombre, telefono, direccion, especialidad)
VALUES (2, 'Gomas y Alineación Pérez', '809-555-0202', 'Av. Independencia #455, Santo Domingo', 'Neumáticos y alineación');
INSERT INTO proveedores_mantenimiento (id_proveedor, nombre, telefono, direccion, especialidad)
VALUES (3, 'AutoElectric del Cibao', '809-555-0203', 'Calle del Sol #33, Santiago', 'Sistema eléctrico');
INSERT INTO proveedores_mantenimiento (id_proveedor, nombre, telefono, direccion, especialidad)
VALUES (4, 'Pintura y Carrocería Méndez', '809-555-0204', 'Autopista Duarte Km 9, Santo Domingo', 'Carrocería y pintura');
INSERT INTO proveedores_mantenimiento (id_proveedor, nombre, telefono, direccion, especialidad)
VALUES (5, 'Lubricentro Express', '809-555-0205', 'Av. España #78, Santo Domingo Este', 'Cambio de aceite y filtros');

-- 7. EMPLEADOS (10 filas) - Personal por sucursal
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (1, 1, 'Carlos', 'Méndez', 'Gerente de sucursal', '809-555-1001', 'carlos.mendez@caribe-rentcar.com', DATE '2019-03-01');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (2, 1, 'Laura', 'Jiménez', 'Agente de alquiler', '809-555-1002', 'laura.jimenez@caribe-rentcar.com', DATE '2021-06-14');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (3, 2, 'Pedro', 'Almonte', 'Gerente de sucursal', '809-555-1003', 'pedro.almonte@caribe-rentcar.com', DATE '2018-11-05');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (4, 2, 'Ana', 'Castillo', 'Agente de alquiler', '809-555-1004', 'ana.castillo@caribe-rentcar.com', DATE '2022-02-01');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (5, 2, 'Luis', 'Rosario', 'Agente de alquiler', '809-555-1005', 'luis.rosario@caribe-rentcar.com', DATE '2023-08-21');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (6, 3, 'Ramón', 'Tavárez', 'Gerente de sucursal', '809-555-1006', 'ramon.tavarez@caribe-rentcar.com', DATE '2020-01-15');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (7, 3, 'Yesenia', 'Peralta', 'Agente de alquiler', '809-555-1007', 'yesenia.peralta@caribe-rentcar.com', DATE '2022-09-12');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (8, 4, 'Miguel', 'Batista', 'Gerente de sucursal', '809-555-1008', 'miguel.batista@caribe-rentcar.com', DATE '2021-04-03');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (9, 4, 'Carolina', 'Reyes', 'Agente de alquiler', '809-555-1009', 'carolina.reyes@caribe-rentcar.com', DATE '2024-01-08');
INSERT INTO empleados (id_empleado, id_sucursal, nombre, apellido, cargo, telefono, correo, fecha_contratacion)
VALUES (10, 5, 'Héctor', 'Vargas', 'Agente de alquiler', '809-555-1010', 'hector.vargas@caribe-rentcar.com', DATE '2023-05-29');

-- 8. VEHICULOS (15 filas) - Flota; kilometraje y estado al 21/11/2026
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (1, 1, 1, 'A512340', 'Toyota', 'Yaris', 2022, 'Blanco', 19040, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (2, 1, 2, 'A512341', 'Kia', 'Picanto', 2023, 'Rojo', 9200, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (3, 1, 3, 'A512342', 'Hyundai', 'Accent', 2021, 'Gris', 35640, 'MANTENIMIENTO');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (4, 2, 1, 'A512343', 'Honda', 'Civic', 2023, 'Negro', 13110, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (5, 2, 2, 'A512344', 'Toyota', 'Corolla', 2024, 'Plateado', 6330, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (6, 2, 4, 'A512345', 'Hyundai', 'Elantra', 2022, 'Azul', 22700, 'ALQUILADO');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (7, 3, 2, 'G304511', 'Toyota', 'RAV4', 2024, 'Blanco', 9030, 'ALQUILADO');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (8, 3, 3, 'G304512', 'Hyundai', 'Tucson', 2023, 'Gris', 16700, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (9, 3, 4, 'G304513', 'Kia', 'Sportage', 2022, 'Rojo', 28770, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (10, 4, 3, 'L208761', 'Toyota', 'Hilux', 2023, 'Blanco', 32100, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (11, 4, 5, 'L208762', 'Mitsubishi', 'L200', 2021, 'Gris', 48940, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (12, 4, 1, 'L208763', 'Ford', 'Ranger', 2024, 'Azul', 5400, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (13, 5, 4, 'A698001', 'Mercedes-Benz', 'C200', 2024, 'Negro', 4570, 'DISPONIBLE');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (14, 5, 2, 'A698002', 'BMW', '320i', 2023, 'Blanco', 9800, 'ALQUILADO');
INSERT INTO vehiculos (id_vehiculo, id_categoria, id_sucursal, placa, marca, modelo, anio, color, kilometraje, estado)
VALUES (15, 3, 5, 'G304514', 'Nissan', 'X-Trail', 2019, 'Verde', 96620, 'BAJA');

-- 9. RESERVAS (12 filas) - Reservas pasadas y futuras
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (1, 1, 1, DATE '2026-01-03', DATE '2026-01-10', DATE '2026-01-14', 'UTILIZADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (2, 3, 10, DATE '2026-03-01', DATE '2026-03-15', DATE '2026-03-20', 'UTILIZADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (3, 4, 13, DATE '2026-03-20', DATE '2026-04-02', DATE '2026-04-05', 'UTILIZADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (4, 6, 8, DATE '2026-06-05', DATE '2026-06-20', DATE '2026-06-27', 'UTILIZADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (5, 8, 9, DATE '2026-08-01', DATE '2026-08-14', DATE '2026-08-21', 'UTILIZADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (6, 10, 7, DATE '2026-11-02', DATE '2026-11-16', DATE '2026-11-23', 'UTILIZADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (7, 13, 12, DATE '2026-05-02', DATE '2026-05-20', DATE '2026-05-24', 'CANCELADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (8, 14, 3, DATE '2026-10-01', DATE '2026-10-10', DATE '2026-10-12', 'CANCELADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (9, 15, 2, DATE '2026-11-15', DATE '2026-12-05', DATE '2026-12-10', 'CONFIRMADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (10, 13, 13, DATE '2026-11-17', DATE '2026-12-18', DATE '2026-12-26', 'CONFIRMADA');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (11, 2, 4, DATE '2026-11-19', DATE '2026-12-01', DATE '2026-12-04', 'PENDIENTE');
INSERT INTO reservas (id_reserva, id_cliente, id_vehiculo, fecha_reserva, fecha_inicio, fecha_fin, estado)
VALUES (12, 5, 10, DATE '2026-11-20', DATE '2026-12-20', DATE '2027-01-02', 'PENDIENTE');

-- 10. ALQUILERES (12 filas) - total = días × (tarifa + seguros)
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (1, 1, 1, 2, 1, DATE '2026-01-10', DATE '2026-01-14', 18500, 8400.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (2, 2, 7, 4, NULL, DATE '2026-02-03', DATE '2026-02-08', 8300, 23250.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (3, 3, 10, 7, 2, DATE '2026-03-15', DATE '2026-03-20', 31200, 25250.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (4, 4, 13, 9, 3, DATE '2026-04-02', DATE '2026-04-05', 4100, 23700.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (5, 5, 4, 2, NULL, DATE '2026-05-11', DATE '2026-05-13', 12800, 5600.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (6, 6, 8, 7, 4, DATE '2026-06-20', DATE '2026-06-27', 15600, 30100.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (7, 7, 5, 5, NULL, DATE '2026-07-04', DATE '2026-07-06', 6100, 5000.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (8, 8, 9, 9, 5, DATE '2026-08-14', DATE '2026-08-21', 27900, 34300.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (9, 9, 11, 10, NULL, DATE '2026-09-25', DATE '2026-09-29', 48420, 20200.00, 'FINALIZADO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (10, 10, 7, 4, 6, DATE '2026-11-16', DATE '2026-11-23', 9030, 32550.00, 'ACTIVO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (11, 11, 14, 5, NULL, DATE '2026-11-18', DATE '2026-11-25', 9800, 55300.00, 'ACTIVO');
INSERT INTO alquileres (id_alquiler, id_cliente, id_vehiculo, id_empleado, id_reserva, fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
VALUES (12, 12, 6, 9, NULL, DATE '2026-11-19', DATE '2026-11-26', 22700, 19600.00, 'ACTIVO');

-- 11. PAGOS (18 filas) - Pagos de alquileres y de multas
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (1, 1, 2, 8400.00, DATE '2026-01-10', 'TRX-2026-0001');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (2, 2, 2, 23250.00, DATE '2026-02-03', 'TRX-2026-0002');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (3, 2, 1, 1500.00, DATE '2026-02-08', 'REC-2026-0003');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (4, 3, 4, 12625.00, DATE '2026-03-15', 'TRX-2026-0004');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (5, 3, 4, 12625.00, DATE '2026-03-21', 'TRX-2026-0005');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (6, 3, 2, 4500.00, DATE '2026-03-21', 'TRX-2026-0006');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (7, 4, 2, 23700.00, DATE '2026-04-02', 'TRX-2026-0007');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (8, 5, 3, 5600.00, DATE '2026-05-11', 'TRX-2026-0008');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (9, 5, 2, 6800.00, DATE '2026-05-13', 'TRX-2026-0009');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (10, 6, 1, 15050.00, DATE '2026-06-20', 'REC-2026-0010');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (11, 6, 1, 15050.00, DATE '2026-06-27', 'REC-2026-0011');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (12, 7, 2, 5000.00, DATE '2026-07-04', 'TRX-2026-0012');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (13, 8, 4, 17150.00, DATE '2026-08-14', 'TRX-2026-0013');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (14, 8, 4, 17150.00, DATE '2026-08-21', 'TRX-2026-0014');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (15, 9, 1, 20200.00, DATE '2026-09-25', 'REC-2026-0015');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (16, 10, 2, 16275.00, DATE '2026-11-16', 'TRX-2026-0016');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (17, 11, 2, 27650.00, DATE '2026-11-18', 'TRX-2026-0017');
INSERT INTO pagos (id_pago, id_alquiler, id_metodo_pago, monto, fecha_pago, referencia)
VALUES (18, 12, 3, 9800.00, DATE '2026-11-19', 'TRX-2026-0018');

-- 12. DEVOLUCIONES (9 filas) - Una por cada alquiler FINALIZADO
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (1, 1, DATE '2026-01-14', 18920, 'LLENO', 'Buen estado', 'Sin novedades');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (2, 2, DATE '2026-02-08', 8910, '3/4', 'Buen estado', 'Devuelto con tanque incompleto');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (3, 3, DATE '2026-03-21', 31980, 'LLENO', 'Golpe leve en parachoques trasero', 'Devuelto con un día de retraso');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (4, 4, DATE '2026-04-05', 4450, 'LLENO', 'Excelente estado', 'Sin novedades');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (5, 5, DATE '2026-05-13', 12990, 'LLENO', 'Rayón en puerta delantera derecha', 'Se cobra multa por daño');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (6, 6, DATE '2026-06-27', 16580, '1/2', 'Buen estado', 'Cliente pagó el combustible faltante en caja');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (7, 7, DATE '2026-07-06', 6330, 'LLENO', 'Buen estado', 'Multa de tránsito notificada después de la devolución');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (8, 8, DATE '2026-08-21', 28770, 'LLENO', 'Buen estado', 'Sin novedades');
INSERT INTO devoluciones (id_devolucion, id_alquiler, fecha_devolucion, km_llegada, nivel_combustible, estado_vehiculo, observaciones)
VALUES (9, 9, DATE '2026-09-29', 48940, '3/4', 'Interior muy sucio', 'Requiere limpieza especial');

-- 13. MULTAS (5 filas) - Cargos extra (pagada: 1 = sí, 0 = no)
INSERT INTO multas (id_multa, id_alquiler, motivo, monto, fecha, pagada)
VALUES (1, 2, 'Devolución con tanque de combustible incompleto (3/4)', 1500.00, DATE '2026-02-08', 1);
INSERT INTO multas (id_multa, id_alquiler, motivo, monto, fecha, pagada)
VALUES (2, 3, 'Retraso en la devolución del vehículo (1 día)', 4500.00, DATE '2026-03-21', 1);
INSERT INTO multas (id_multa, id_alquiler, motivo, monto, fecha, pagada)
VALUES (3, 5, 'Rayón en puerta delantera derecha', 6800.00, DATE '2026-05-13', 1);
INSERT INTO multas (id_multa, id_alquiler, motivo, monto, fecha, pagada)
VALUES (4, 7, 'Multa de tránsito por exceso de velocidad (DIGESETT)', 3000.00, DATE '2026-07-20', 0);
INSERT INTO multas (id_multa, id_alquiler, motivo, monto, fecha, pagada)
VALUES (5, 9, 'Limpieza especial del interior del vehículo', 2000.00, DATE '2026-09-29', 0);

-- 14. ALQUILER_SEGURO (15 filas) - costo_total = días × costo diario del seguro
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (1, 1, 1200.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (2, 1, 1500.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (2, 2, 2750.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (3, 2, 2750.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (4, 3, 2700.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (5, 1, 600.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (6, 1, 2100.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (6, 4, 1400.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (8, 3, 6300.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (8, 4, 1400.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (9, 2, 2200.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (10, 1, 2100.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (10, 2, 3850.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (11, 3, 6300.00);
INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
VALUES (12, 1, 2100.00);

-- 15. MANTENIMIENTOS (10 filas) - Servicios preventivos y correctivos
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (1, 1, 5, DATE '2026-02-15', 'PREVENTIVO', 'Cambio de aceite y filtros', 3500.00, 19040);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (2, 3, 2, DATE '2026-03-08', 'PREVENTIVO', 'Rotación de gomas y alineación', 2800.00, 35520);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (3, 7, 1, DATE '2026-03-02', 'PREVENTIVO', 'Servicio de mantenimiento de 10,000 km', 7500.00, 9030);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (4, 10, 4, DATE '2026-03-25', 'CORRECTIVO', 'Reparación de parachoques trasero', 12500.00, 32100);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (5, 4, 4, DATE '2026-05-20', 'CORRECTIVO', 'Pulido y pintura de puerta delantera derecha', 6800.00, 13110);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (6, 11, 3, DATE '2026-06-10', 'CORRECTIVO', 'Reemplazo de alternador', 9400.00, 48420);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (7, 8, 5, DATE '2026-07-05', 'PREVENTIVO', 'Cambio de aceite y filtro de aire', 3900.00, 16700);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (8, 13, 1, DATE '2026-08-30', 'PREVENTIVO', 'Servicio general de 5,000 km', 11200.00, 4570);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (9, 15, 1, DATE '2026-10-18', 'CORRECTIVO', 'Diagnóstico de motor: falla mayor, vehículo dado de baja', 4500.00, 96620);
INSERT INTO mantenimientos (id_mantenimiento, id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
VALUES (10, 3, 1, DATE '2026-11-19', 'CORRECTIVO', 'Reparación del sistema de frenos', 8700.00, 35640);

COMMIT;

-- Ajustar las IDENTITY para que continúen después del último ID insertado
ALTER TABLE metodos_pago MODIFY id_metodo_pago GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE sucursales MODIFY id_sucursal GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE clientes MODIFY id_cliente GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE categorias_vehiculo MODIFY id_categoria GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE seguros MODIFY id_seguro GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE proveedores_mantenimiento MODIFY id_proveedor GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE empleados MODIFY id_empleado GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE vehiculos MODIFY id_vehiculo GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE reservas MODIFY id_reserva GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE alquileres MODIFY id_alquiler GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE pagos MODIFY id_pago GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE devoluciones MODIFY id_devolucion GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE multas MODIFY id_multa GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE mantenimientos MODIFY id_mantenimiento GENERATED BY DEFAULT AS IDENTITY (START WITH LIMIT VALUE);

-- Verificación: cantidad de filas por tabla
SELECT 'metodos_pago' AS tabla, COUNT(*) AS filas FROM metodos_pago
UNION ALL SELECT 'sucursales' AS tabla, COUNT(*) AS filas FROM sucursales
UNION ALL SELECT 'clientes' AS tabla, COUNT(*) AS filas FROM clientes
UNION ALL SELECT 'categorias_vehiculo' AS tabla, COUNT(*) AS filas FROM categorias_vehiculo
UNION ALL SELECT 'seguros' AS tabla, COUNT(*) AS filas FROM seguros
UNION ALL SELECT 'proveedores_mantenimiento' AS tabla, COUNT(*) AS filas FROM proveedores_mantenimiento
UNION ALL SELECT 'empleados' AS tabla, COUNT(*) AS filas FROM empleados
UNION ALL SELECT 'vehiculos' AS tabla, COUNT(*) AS filas FROM vehiculos
UNION ALL SELECT 'reservas' AS tabla, COUNT(*) AS filas FROM reservas
UNION ALL SELECT 'alquileres' AS tabla, COUNT(*) AS filas FROM alquileres
UNION ALL SELECT 'pagos' AS tabla, COUNT(*) AS filas FROM pagos
UNION ALL SELECT 'devoluciones' AS tabla, COUNT(*) AS filas FROM devoluciones
UNION ALL SELECT 'multas' AS tabla, COUNT(*) AS filas FROM multas
UNION ALL SELECT 'alquiler_seguro' AS tabla, COUNT(*) AS filas FROM alquiler_seguro
UNION ALL SELECT 'mantenimientos' AS tabla, COUNT(*) AS filas FROM mantenimientos;
