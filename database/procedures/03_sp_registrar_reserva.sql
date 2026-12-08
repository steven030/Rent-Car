CREATE OR REPLACE PROCEDURE sp_registrar_reserva (
    p_id_cliente   IN  clientes.id_cliente%TYPE,
    p_id_vehiculo  IN  vehiculos.id_vehiculo%TYPE,
    p_fecha_inicio IN  DATE,
    p_fecha_fin    IN  DATE,
    p_id_reserva   OUT reservas.id_reserva%TYPE
) AS
    v_cnt    NUMBER;
    v_estado vehiculos.estado%TYPE;
BEGIN
    IF p_fecha_inicio < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(-20040, 'La fecha de inicio no puede estar en el pasado.');
    END IF;
    IF p_fecha_fin <= p_fecha_inicio THEN
        RAISE_APPLICATION_ERROR(-20041, 'La fecha de fin debe ser mayor que la fecha de inicio.');
    END IF;

    SELECT COUNT(*) INTO v_cnt FROM clientes WHERE id_cliente = p_id_cliente;
    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20042, 'El cliente no existe.');
    END IF;

    BEGIN
        SELECT estado INTO v_estado
          FROM vehiculos WHERE id_vehiculo = p_id_vehiculo FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20043, 'El vehículo no existe.');
    END;

    IF v_estado = 'BAJA' THEN
        RAISE_APPLICATION_ERROR(-20044, 'El vehículo está dado de baja.');
    END IF;

    SELECT COUNT(*) INTO v_cnt
      FROM reservas
     WHERE id_vehiculo = p_id_vehiculo
       AND estado IN ('PENDIENTE', 'CONFIRMADA')
       AND fecha_inicio <= p_fecha_fin
       AND fecha_fin    >= p_fecha_inicio;
    IF v_cnt > 0 THEN
        RAISE_APPLICATION_ERROR(-20045, 'El vehículo ya está reservado en esas fechas.');
    END IF;

    SELECT COUNT(*) INTO v_cnt
      FROM alquileres
     WHERE id_vehiculo = p_id_vehiculo
       AND estado = 'ACTIVO'
       AND fecha_salida              <= p_fecha_fin
       AND fecha_devolucion_prevista >= p_fecha_inicio;
    IF v_cnt > 0 THEN
        RAISE_APPLICATION_ERROR(-20046, 'El vehículo está alquilado en esas fechas.');
    END IF;

    INSERT INTO reservas (id_cliente, id_vehiculo, fecha_inicio, fecha_fin)
    VALUES (p_id_cliente, p_id_vehiculo, p_fecha_inicio, p_fecha_fin)
    RETURNING id_reserva INTO p_id_reserva;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_registrar_reserva;
/
SHOW ERRORS
