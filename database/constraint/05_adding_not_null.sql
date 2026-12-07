-- Correciones a tablas del project con respecto a los constraint

-- 1. METODOS_PAGO
ALTER TABLE metodos_pago MODIFY (
    nombre NOT NULL,
    activo NOT NULL
);


-- 2. SUCURSALES
ALTER TABLE sucursales MODIFY (
    nombre NOT NULL,
    direccion NOT NULL,
    ciudad NOT NULL
);


-- 3. CLIENTES
ALTER TABLE clientes MODIFY (
    nombre NOT NULL,
    apellido NOT NULL,
    documento_identidad NOT NULL,
    licencia_conducir NOT NULL,
    telefono NOT NULL
);


-- 4. CATEGORIAS_VEHICULO
ALTER TABLE categorias_vehiculo MODIFY (
    nombre NOT NULL,
    tarifa_diaria NOT NULL
);


-- 5. SEGUROS
ALTER TABLE seguros MODIFY (
    nombre NOT NULL,
    costo_diario NOT NULL
);


-- 6. PROVEEDORES_MANTENIMIENTO
ALTER TABLE proveedores_mantenimiento MODIFY (
    nombre NOT NULL
);


-- 7. EMPLEADOS
ALTER TABLE empleados MODIFY (
    id_sucursal NOT NULL,
    nombre NOT NULL,
    apellido NOT NULL,
    cargo NOT NULL,
    fecha_contratacion NOT NULL
);


-- 8. VEHICULOS
ALTER TABLE vehiculos MODIFY (
    id_categoria NOT NULL,
    id_sucursal NOT NULL,
    placa NOT NULL,
    marca NOT NULL,
    modelo NOT NULL,
    anio NOT NULL,
    kilometraje NOT NULL,
    estado NOT NULL
);


-- 9. RESERVAS
ALTER TABLE reservas MODIFY (
    id_cliente NOT NULL,
    id_vehiculo NOT NULL,
    fecha_reserva NOT NULL,
    fecha_inicio NOT NULL,
    fecha_fin NOT NULL,
    estado NOT NULL
);


-- 10. ALQUILERES
ALTER TABLE alquileres MODIFY (
    id_cliente NOT NULL,
    id_vehiculo NOT NULL,
    id_empleado NOT NULL,
    fecha_salida NOT NULL,
    fecha_devolucion_prevista NOT NULL,
    km_salida NOT NULL,
    total NOT NULL,
    estado NOT NULL
);


-- 11. PAGOS
ALTER TABLE pagos MODIFY (
    id_alquiler NOT NULL,
    id_metodo_pago NOT NULL,
    monto NOT NULL,
    fecha_pago NOT NULL
);


-- 12. DEVOLUCIONES
ALTER TABLE devoluciones MODIFY (
    id_alquiler NOT NULL,
    fecha_devolucion NOT NULL,
    km_llegada NOT NULL,
    estado_vehiculo NOT NULL
);


-- 13. MULTAS
ALTER TABLE multas MODIFY (
    id_alquiler NOT NULL,
    motivo NOT NULL,
    monto NOT NULL,
    fecha NOT NULL,
    pagada NOT NULL
);


-- 14. ALQUILER_SEGURO
ALTER TABLE alquiler_seguro MODIFY (
    costo_total NOT NULL
);


-- 15. MANTENIMIENTOS
ALTER TABLE mantenimientos MODIFY (
    id_vehiculo NOT NULL,
    id_proveedor NOT NULL,
    fecha NOT NULL,
    tipo NOT NULL,
    costo NOT NULL
);
