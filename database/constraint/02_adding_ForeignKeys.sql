
-- Claves foraneas de las tablas del sistema Rent-Car

-- EMPLEADOS -> SUCURSALES
ALTER TABLE empleados
    ADD CONSTRAINT fk_emp_sucursal
    FOREIGN KEY (id_sucursal)
    REFERENCES sucursales(id_sucursal);

-- VEHICULOS -> CATEGORIAS_VEHICULO Y SUCURSALES
ALTER TABLE vehiculos
    ADD CONSTRAINT fk_veh_categoria
    FOREIGN KEY (id_categoria)
    REFERENCES categorias_vehiculo(id_categoria);

ALTER TABLE vehiculos
    ADD CONSTRAINT fk_veh_sucursal
    FOREIGN KEY (id_sucursal)
    REFERENCES sucursales(id_sucursal);

-- RESERVAS -> CLIENTES Y VEHICULOS
ALTER TABLE reservas
    ADD CONSTRAINT fk_res_cliente
    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente);

ALTER TABLE reservas
    ADD CONSTRAINT fk_res_vehiculo
    FOREIGN KEY (id_vehiculo)
    REFERENCES vehiculos(id_vehiculo);

-- ALQUILERES -> CLIENTES, VEHICULOS Y EMPLEADOS
ALTER TABLE alquileres
    ADD CONSTRAINT fk_alq_cliente
    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente);

ALTER TABLE alquileres
    ADD CONSTRAINT fk_alq_vehiculo
    FOREIGN KEY (id_vehiculo)
    REFERENCES vehiculos(id_vehiculo);

ALTER TABLE alquileres
    ADD CONSTRAINT fk_alq_empleado
    FOREIGN KEY (id_empleado)
    REFERENCES empleados(id_empleado);

-- ALQUILERES -> RESERVAS (RESERVA OPCIONAL)
ALTER TABLE alquileres
    ADD CONSTRAINT fk_alq_reserva
    FOREIGN KEY (id_reserva)
    REFERENCES reservas(id_reserva);

-- PAGOS -> ALQUILERES Y METODOS_PAGO
ALTER TABLE pagos
    ADD CONSTRAINT fk_pago_alquiler
    FOREIGN KEY (id_alquiler)
    REFERENCES alquileres(id_alquiler);

ALTER TABLE pagos
    ADD CONSTRAINT fk_pago_metodo
    FOREIGN KEY (id_metodo_pago)
    REFERENCES metodos_pago(id_metodo_pago);

-- DEVOLUCIONES -> ALQUILERES
ALTER TABLE devoluciones
    ADD CONSTRAINT fk_dev_alquiler
    FOREIGN KEY (id_alquiler)
    REFERENCES alquileres(id_alquiler);

-- MULTAS -> ALQUILERES
ALTER TABLE multas
    ADD CONSTRAINT fk_multa_alquiler
    FOREIGN KEY (id_alquiler)
    REFERENCES alquileres(id_alquiler);

-- ALQUILER_SEGURO -> ALQUILERES Y SEGUROS
ALTER TABLE alquiler_seguro
    ADD CONSTRAINT fk_as_alquiler
    FOREIGN KEY (id_alquiler)
    REFERENCES alquileres(id_alquiler);

ALTER TABLE alquiler_seguro
    ADD CONSTRAINT fk_as_seguro
    FOREIGN KEY (id_seguro)
    REFERENCES seguros(id_seguro);

-- MANTENIMIENTOS -> VEHICULOS Y PROVEEDORES_MANTENIMIENTO
ALTER TABLE mantenimientos
    ADD CONSTRAINT fk_mant_vehiculo
    FOREIGN KEY (id_vehiculo)
    REFERENCES vehiculos(id_vehiculo);

ALTER TABLE mantenimientos
    ADD CONSTRAINT fk_mant_proveedor
    FOREIGN KEY (id_proveedor)
    REFERENCES proveedores_mantenimiento(id_proveedor);
