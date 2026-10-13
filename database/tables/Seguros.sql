-- 12. SEGUROS

CREATE TABLE seguros (
    id_seguro INT AUTO_INCREMENT,
    nombre VARCHAR(60),
    descripcion VARCHAR(200),
    costo_diario DECIMAL(10,2),
    cobertura_maxima DECIMAL(12,2),

    PRIMARY KEY (id_seguro)
) ENGINE = InnoDB;