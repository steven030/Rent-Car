-- 15. MANTENIMIENTOS

CREATE TABLE mantenimientos (
    id_mantenimiento INT AUTO_INCREMENT,
    id_vehiculo INT,
    id_proveedor INT,
    fecha DATE,
    tipo VARCHAR(20),
    descripcion VARCHAR(255),
    costo DECIMAL(10,2),
    kilometraje INT,

    PRIMARY KEY (id_mantenimiento),

    CONSTRAINT fk_mantenimientos_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculos (id_vehiculo),

    CONSTRAINT fk_mantenimientos_proveedor
        FOREIGN KEY (id_proveedor)
        REFERENCES proveedores_mantenimiento (id_proveedor)
) ENGINE = InnoDB;