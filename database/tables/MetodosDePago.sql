-- 1. MÉTODOS DE PAGO

CREATE TABLE metodos_pago (
    id_metodo_pago INT AUTO_INCREMENT,
    nombre VARCHAR(40),
    descripcion VARCHAR(100),
    activo BOOLEAN,

    PRIMARY KEY (id_metodo_pago)
) ENGINE = InnoDB;


