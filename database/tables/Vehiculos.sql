-- 6. VEHÍCULOS

CREATE TABLE vehiculos (
    id_vehiculo INT AUTO_INCREMENT,
    id_categoria INT,
    id_sucursal INT,
    placa VARCHAR(10),
    marca VARCHAR(40),
    modelo VARCHAR(40),
    anio SMALLINT,
    color VARCHAR(30),
    kilometraje INT,
    estado VARCHAR(20),

    PRIMARY KEY (id_vehiculo),

    CONSTRAINT fk_vehiculos_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categorias_vehiculo (id_categoria),

    CONSTRAINT fk_vehiculos_sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES sucursales (id_sucursal)
) ENGINE = InnoDB;