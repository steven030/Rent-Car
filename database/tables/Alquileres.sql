-- 8. ALQUILERES

CREATE TABLE alquileres (
    id_alquiler INT AUTO_INCREMENT,
    id_cliente INT,
    id_vehiculo INT,
    id_empleado INT,
    id_reserva INT,
    fecha_salida DATE,
    fecha_devolucion_prevista DATE,
    km_salida INT,
    total DECIMAL(10,2),
    estado VARCHAR(20),

    PRIMARY KEY (id_alquiler),

    CONSTRAINT fk_alquileres_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes (id_cliente),

    CONSTRAINT fk_alquileres_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculos (id_vehiculo),

    CONSTRAINT fk_alquileres_empleado
        FOREIGN KEY (id_empleado)
        REFERENCES empleados (id_empleado),

    CONSTRAINT fk_alquileres_reserva
        FOREIGN KEY (id_reserva)
        REFERENCES reservas (id_reserva)
) ENGINE = InnoDB;