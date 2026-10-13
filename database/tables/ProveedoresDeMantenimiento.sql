-- 14. PROVEEDORES DE MANTENIMIENTO

CREATE TABLE proveedores_mantenimiento (
    id_proveedor INT AUTO_INCREMENT,
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(150),
    especialidad VARCHAR(80),

    PRIMARY KEY (id_proveedor)
) ENGINE = InnoDB;