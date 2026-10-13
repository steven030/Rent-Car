-- Restricciones UNIQUE para el sistema Rent-Car

-- CATEGORIAS_VEHICULO
ALTER TABLE categorias_vehiculo
    ADD CONSTRAINT uk_categorias_vehiculo_nombre UNIQUE (nombre);

-- EMPLEADOS
ALTER TABLE empleados
    ADD CONSTRAINT uk_empleados_correo UNIQUE (correo);

-- CLIENTES
ALTER TABLE clientes
    ADD CONSTRAINT uk_clientes_documento UNIQUE (documento_identidad);

ALTER TABLE clientes
    ADD CONSTRAINT uk_clientes_correo UNIQUE (correo);

-- VEHICULOS
ALTER TABLE vehiculos
    ADD CONSTRAINT uk_vehiculos_placa UNIQUE (placa);

-- ALQUILERES
ALTER TABLE alquileres
    ADD CONSTRAINT uk_alquileres_reserva UNIQUE (id_reserva);

-- METODOS_PAGO
ALTER TABLE metodos_pago
    ADD CONSTRAINT uk_metodos_pago_nombre UNIQUE (nombre);

-- DEVOLUCIONES
ALTER TABLE devoluciones
    ADD CONSTRAINT uk_devoluciones_alquiler UNIQUE (id_alquiler);

-- SEGUROS
ALTER TABLE seguros
    ADD CONSTRAINT uk_seguros_nombre UNIQUE (nombre);
