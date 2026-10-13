-- 2. SUCURSALES

CREATE TABLE sucursales (
    id_sucursal INT AUTO_INCREMENT,
    nombre VARCHAR(80),
    direccion VARCHAR(150),
    ciudad VARCHAR(60),
    telefono VARCHAR(20),

    PRIMARY KEY (id_sucursal)
) ENGINE = InnoDB;