CREATE DATABASE IF NOT EXISTS alquiler_vehiculos
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE alquiler_vehiculos;


-- 1. MÉTODOS DE PAGO

CREATE TABLE metodos_pago (
    id_metodo_pago INT AUTO_INCREMENT,
    nombre VARCHAR(40),
    descripcion VARCHAR(100),
    activo BOOLEAN,

    PRIMARY KEY (id_metodo_pago)
) ENGINE = InnoDB;


-- 2. SUCURSALES

CREATE TABLE sucursales (
    id_sucursal INT AUTO_INCREMENT,
    nombre VARCHAR(80),
    direccion VARCHAR(150),
    ciudad VARCHAR(60),
    telefono VARCHAR(20),

    PRIMARY KEY (id_sucursal)
) ENGINE = InnoDB;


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


-- 5. CATEGORÍAS DE VEHÍCULOS

CREATE TABLE categorias_vehiculo (
    id_categoria INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    descripcion VARCHAR(150),
    tarifa_diaria DECIMAL(10,2),

    PRIMARY KEY (id_categoria)
) ENGINE = InnoDB;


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


-- 7. RESERVAS

CREATE TABLE reservas (
    id_reserva INT AUTO_INCREMENT,
    id_cliente INT,
    id_vehiculo INT,
    fecha_reserva DATE,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(20),

    PRIMARY KEY (id_reserva),

    CONSTRAINT fk_reservas_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes (id_cliente),

    CONSTRAINT fk_reservas_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculos (id_vehiculo)
) ENGINE = InnoDB;


-- 8. ALQUILERES

CREATE TABLE alquileres (
    id_alquiler INT AUTO_INCREMENT,
    id_cliente INT,
    id_vehiculo INT,
    id_empleado INT,
    id_reserva INT,
    fecha_salida DATE,
    fecha_devolucion_prevista DATE,
    km_salida INT,
    total DECIMAL(10,2),
    estado VARCHAR(20),

    PRIMARY KEY (id_alquiler),

    CONSTRAINT fk_alquileres_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes (id_cliente),

    CONSTRAINT fk_alquileres_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculos (id_vehiculo),

    CONSTRAINT fk_alquileres_empleado
        FOREIGN KEY (id_empleado)
        REFERENCES empleados (id_empleado),

    CONSTRAINT fk_alquileres_reserva
        FOREIGN KEY (id_reserva)
        REFERENCES reservas (id_reserva)
) ENGINE = InnoDB;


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


-- 10. DEVOLUCIONES

CREATE TABLE devoluciones (
    id_devolucion INT AUTO_INCREMENT,
    id_alquiler INT,
    fecha_devolucion DATE,
    km_llegada INT,
    nivel_combustible VARCHAR(20),
    estado_vehiculo VARCHAR(100),
    observaciones VARCHAR(255),

    PRIMARY KEY (id_devolucion),

    CONSTRAINT fk_devoluciones_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler)
) ENGINE = InnoDB;


-- 11. MULTAS

CREATE TABLE multas (
    id_multa INT AUTO_INCREMENT,
    id_alquiler INT,
    motivo VARCHAR(150),
    monto DECIMAL(10,2),
    fecha DATE,
    pagada BOOLEAN,

    PRIMARY KEY (id_multa),

    CONSTRAINT fk_multas_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler)
) ENGINE = InnoDB;


-- 12. SEGUROS

CREATE TABLE seguros (
    id_seguro INT AUTO_INCREMENT,
    nombre VARCHAR(60),
    descripcion VARCHAR(200),
    costo_diario DECIMAL(10,2),
    cobertura_maxima DECIMAL(12,2),

    PRIMARY KEY (id_seguro)
) ENGINE = InnoDB;


-- 13. SEGUROS CONTRATADOS POR ALQUILER

CREATE TABLE alquiler_seguro (
    id_alquiler INT,
    id_seguro INT,
    costo_total DECIMAL(10,2),

    PRIMARY KEY (id_alquiler, id_seguro),

    CONSTRAINT fk_alquiler_seguro_alquiler
        FOREIGN KEY (id_alquiler)
        REFERENCES alquileres (id_alquiler),

    CONSTRAINT fk_alquiler_seguro_seguro
        FOREIGN KEY (id_seguro)
        REFERENCES seguros (id_seguro)
) ENGINE = InnoDB;


-- 14. PROVEEDORES DE MANTENIMIENTO

CREATE TABLE proveedores_mantenimiento (
    id_proveedor INT AUTO_INCREMENT,
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(150),
    especialidad VARCHAR(80),

    PRIMARY KEY (id_proveedor)
) ENGINE = InnoDB;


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