-- 3. EMPLEADOS

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT,
    id_sucursal INT,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    cargo VARCHAR(50),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    fecha_contratacion DATE,

    PRIMARY KEY (id_empleado),

    CONSTRAINT fk_empleados_sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES sucursales (id_sucursal)
) ENGINE = InnoDB;
