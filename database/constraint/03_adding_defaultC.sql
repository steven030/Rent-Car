-- Sentencias ALTER TABLE para asignar valores DEFAULT en Oracle Database

-- VEHICULOS
ALTER TABLE vehiculos MODIFY kilometraje DEFAULT 0;
ALTER TABLE vehiculos MODIFY estado DEFAULT 'DISPONIBLE';

-- RESERVAS
ALTER TABLE reservas MODIFY fecha_reserva DEFAULT SYSDATE;
ALTER TABLE reservas MODIFY estado DEFAULT 'PENDIENTE';

-- ALQUILERES
ALTER TABLE alquileres MODIFY estado DEFAULT 'ACTIVO';

-- METODOS_PAGO
ALTER TABLE metodos_pago MODIFY activo DEFAULT 1;

-- PAGOS
ALTER TABLE pagos MODIFY fecha_pago DEFAULT SYSDATE;

-- MULTAS
ALTER TABLE multas MODIFY pagada DEFAULT 0;
