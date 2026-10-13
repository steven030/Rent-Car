-- 7. RESERVAS

CREATE TABLE reservas (
    id_reserva INT AUTO_INCREMENT,
    id_cliente INT,
    id_vehiculo INT,
    fecha_reserva DATE,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(20),

    PRIMARY KEY (id_reserva),

    CONSTRAINT fk_reservas_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes (id_cliente),

    CONSTRAINT fk_reservas_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculos (id_vehiculo)
) ENGINE = InnoDB;