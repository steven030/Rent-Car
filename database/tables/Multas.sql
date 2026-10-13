-- 11. MULTAS

CREATE TABLE multas (
    id_multa INT AUTO_INCREMENT,
    id_alquiler INT,
    motivo VARCHAR(150),
    monto DECIMAL(10,2),
    fecha DATE,
    pagada BOOLEAN,

    PRIMARY KEY (id_multa),

    CONSTRAINT fk_multas_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler)
) ENGINE = InnoDB;