-- 5. CATEGORÍAS DE VEHÍCULOS

CREATE TABLE categorias_vehiculo (
    id_categoria INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    descripcion VARCHAR(150),
    tarifa_diaria DECIMAL(10,2),

    PRIMARY KEY (id_categoria)
) ENGINE = InnoDB;