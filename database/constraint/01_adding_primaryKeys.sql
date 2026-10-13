
-- Claves primarias de las tablas del sistema Rent-Car

ALTER TABLE sucursales
    ADD CONSTRAINT pk_sucursales PRIMARY KEY (id_sucursal);

ALTER TABLE empleados
    ADD CONSTRAINT pk_empleados PRIMARY KEY (id_empleado);

ALTER TABLE clientes
    ADD CONSTRAINT pk_clientes PRIMARY KEY (id_cliente);

ALTER TABLE categorias_vehiculo
    ADD CONSTRAINT pk_categorias_vehiculo PRIMARY KEY (id_categoria);

ALTER TABLE vehiculos
    ADD CONSTRAINT pk_vehiculos PRIMARY KEY (id_vehiculo);

ALTER TABLE proveedores_mantenimiento
    ADD CONSTRAINT pk_proveedores_mant PRIMARY KEY (id_proveedor);

ALTER TABLE mantenimientos
    ADD CONSTRAINT pk_mantenimientos PRIMARY KEY (id_mantenimiento);

ALTER TABLE reservas
    ADD CONSTRAINT pk_reservas PRIMARY KEY (id_reserva);

ALTER TABLE alquileres
    ADD CONSTRAINT pk_alquileres PRIMARY KEY (id_alquiler);

ALTER TABLE metodos_pago
    ADD CONSTRAINT pk_metodos_pago PRIMARY KEY (id_metodo_pago);

ALTER TABLE pagos
    ADD CONSTRAINT pk_pagos PRIMARY KEY (id_pago);

ALTER TABLE devoluciones
    ADD CONSTRAINT pk_devoluciones PRIMARY KEY (id_devolucion);

ALTER TABLE multas
    ADD CONSTRAINT pk_multas PRIMARY KEY (id_multa);

ALTER TABLE seguros
    ADD CONSTRAINT pk_seguros PRIMARY KEY (id_seguro);

ALTER TABLE alquiler_seguro
    ADD CONSTRAINT pk_alquiler_seguro
    PRIMARY KEY (id_alquiler, id_seguro);
