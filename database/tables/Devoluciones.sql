-- 10. DEVOLUCIONES

CREATE TABLE devoluciones (
    id_devolucion INT AUTO_INCREMENT,
    id_alquiler INT,
    fecha_devolucion DATE,
    km_llegada INT,
    nivel_combustible VARCHAR(20),
    estado_vehiculo VARCHAR(100),
    observaciones VARCHAR(255),

    PRIMARY KEY (id_devolucion),

    CONSTRAINT fk_devoluciones_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler)
) ENGINE = InnoDB;
