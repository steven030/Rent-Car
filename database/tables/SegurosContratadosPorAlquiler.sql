-- 13. SEGUROS CONTRATADOS POR ALQUILER

CREATE TABLE alquiler_seguro (
    id_alquiler INT,
    id_seguro INT,
    costo_total DECIMAL(10,2),

    PRIMARY KEY (id_alquiler, id_seguro),

    CONSTRAINT fk_alquiler_seguro_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler),

    CONSTRAINT fk_alquiler_seguro_seguro
        FOREIGN KEY (id_seguro)
        REFERENCES seguros (id_seguro)
) ENGINE = InnoDB;