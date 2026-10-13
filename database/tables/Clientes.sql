-- 4. CLIENTES

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT,
    nombre VARCHAR(60),
    apellido VARCHAR(60),
    documento_identidad VARCHAR(20),
    licencia_conducir VARCHAR(30),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(150),

    PRIMARY KEY (id_cliente)
) ENGINE = InnoDB;
