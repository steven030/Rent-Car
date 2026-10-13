-- Índices para optimizar consultas y uniones (Foreign Keys y filtros clave)

-- EMPLEADOS
CREATE INDEX idx_emp_sucursal ON empleados(id_sucursal);

-- VEHICULOS
CREATE INDEX idx_veh_categoria ON vehiculos(id_categoria);
CREATE INDEX idx_veh_sucursal ON vehiculos(id_sucursal);
CREATE INDEX idx_veh_estado ON vehiculos(estado);

-- MANTENIMIENTOS
CREATE INDEX idx_mant_vehiculo ON mantenimientos(id_vehiculo);
CREATE INDEX idx_mant_proveedor ON mantenimientos(id_proveedor);

-- RESERVAS
CREATE INDEX idx_res_cliente ON reservas(id_cliente);
CREATE INDEX idx_res_vehiculo ON reservas(id_vehiculo);
CREATE INDEX idx_res_estado ON reservas(estado);

-- ALQUILERES
CREATE INDEX idx_alq_cliente ON alquileres(id_cliente);
CREATE INDEX idx_alq_vehiculo ON alquileres(id_vehiculo);
CREATE INDEX idx_alq_empleado ON alquileres(id_empleado);
CREATE INDEX idx_alq_estado ON alquileres(estado);

-- PAGOS
CREATE INDEX idx_pag_alquiler ON pagos(id_alquiler);
CREATE INDEX idx_pag_metodo ON pagos(id_metodo_pago);

-- MULTAS
CREATE INDEX idx_multas_alquiler ON multas(id_alquiler);