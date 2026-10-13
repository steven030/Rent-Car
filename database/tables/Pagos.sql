-- 9. PAGOS

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT,
    id_alquiler INT,
    id_metodo_pago INT,
    monto DECIMAL(10,2),
    fecha_pago DATE,
    referencia VARCHAR(50),

    PRIMARY KEY (id_pago),

    CONSTRAINT fk_pagos_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler),

    CONSTRAINT fk_pagos_metodo
        FOREIGN KEY (id_metodo_pago)
        REFERENCES metodos_pago (id_metodo_pago)
) ENGINE = InnoDB;