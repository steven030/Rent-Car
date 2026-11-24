CREATE OR REPLACE PROCEDURE sp_registrar_alquiler (
    p_id_cliente                IN  clientes.id_cliente%TYPE,
    p_id_vehiculo               IN  vehiculos.id_vehiculo%TYPE,
    p_id_empleado               IN  empleados.id_empleado%TYPE,
    p_fecha_devolucion_prevista IN  DATE,
    p_fecha_salida              IN  DATE DEFAULT TRUNC(SYSDATE),
    p_id_reserva                IN  reservas.id_reserva%TYPE DEFAULT NULL,
    p_seguros                   IN  SYS.ODCINUMBERLIST DEFAULT NULL,
    p_id_alquiler               OUT alquileres.id_alquiler%TYPE
) AS
    v_licencia     clientes.licencia_conducir%TYPE;
    v_cnt          NUMBER;
    v_estado       vehiculos.estado%TYPE;
    v_km           vehiculos.kilometraje%TYPE;
    v_res_cliente  reservas.id_cliente%TYPE;
    v_res_vehiculo reservas.id_vehiculo%TYPE;
    v_res_estado   reservas.estado%TYPE;
    v_total        NUMBER;
    v_dias         NUMBER;
BEGIN
    BEGIN
        SELECT licencia_conducir INTO v_licencia
          FROM clientes WHERE id_cliente = p_id_cliente;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20010, 'El cliente no existe.');
    END;
    IF v_licencia IS NULL THEN
        RAISE_APPLICATION_ERROR(-20011, 'El cliente no tiene licencia de conducir registrada.');
    END IF;

    SELECT COUNT(*) INTO v_cnt FROM empleados WHERE id_empleado = p_id_empleado;
    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'El empleado no existe.');
    END IF;

    BEGIN
        SELECT estado, kilometraje INTO v_estado, v_km
          FROM vehiculos WHERE id_vehiculo = p_id_vehiculo FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20013, 'El vehículo no existe.');
    END;
    IF v_estado <> 'DISPONIBLE' THEN
        RAISE_APPLICATION_ERROR(-20014, 'El vehículo no está disponible (estado: ' || v_estado || ').');
    END IF;

    IF p_id_reserva IS NOT NULL THEN
        BEGIN
            SELECT id_cliente, id_vehiculo, estado
              INTO v_res_cliente, v_res_vehiculo, v_res_estado
              FROM reservas WHERE id_reserva = p_id_reserva FOR UPDATE;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20015, 'La reserva indicada no existe.');
        END;
        IF v_res_cliente <> p_id_cliente OR v_res_vehiculo <> p_id_vehiculo THEN
            RAISE_APPLICATION_ERROR(-20016, 'La reserva no corresponde a este cliente y vehículo.');
        END IF;
        IF v_res_estado NOT IN ('PENDIENTE', 'CONFIRMADA') THEN
            RAISE_APPLICATION_ERROR(-20017, 'La reserva está en estado ' || v_res_estado || ' y no se puede usar.');
        END IF;
    END IF;

    SELECT COUNT(*) INTO v_cnt
      FROM reservas
     WHERE id_vehiculo = p_id_vehiculo
       AND estado IN ('PENDIENTE', 'CONFIRMADA')
       AND id_reserva <> NVL(p_id_reserva, -1)
       AND fecha_inicio <= p_fecha_devolucion_prevista
       AND fecha_fin    >= p_fecha_salida;
    IF v_cnt > 0 THEN
        RAISE_APPLICATION_ERROR(-20018, 'El vehículo tiene una reserva vigente que choca con ese período.');
    END IF;

    sp_calcular_costo_alquiler(p_id_vehiculo, p_fecha_salida, p_fecha_devolucion_prevista,
                               p_seguros, v_total);
    v_dias := GREATEST(TRUNC(p_fecha_devolucion_prevista) - TRUNC(p_fecha_salida), 1);

    INSERT INTO alquileres (id_cliente, id_vehiculo, id_empleado, id_reserva,
                            fecha_salida, fecha_devolucion_prevista, km_salida, total, estado)
    VALUES (p_id_cliente, p_id_vehiculo, p_id_empleado, p_id_reserva,
            p_fecha_salida, p_fecha_devolucion_prevista, v_km, v_total, 'ACTIVO')
    RETURNING id_alquiler INTO p_id_alquiler;

    IF p_seguros IS NOT NULL AND p_seguros.COUNT > 0 THEN
        INSERT INTO alquiler_seguro (id_alquiler, id_seguro, costo_total)
        SELECT p_id_alquiler, s.id_seguro, s.costo_diario * v_dias
          FROM seguros s
         WHERE s.id_seguro IN (SELECT column_value FROM TABLE(p_seguros));
    END IF;

    UPDATE vehiculos SET estado = 'ALQUILADO' WHERE id_vehiculo = p_id_vehiculo;

    IF p_id_reserva IS NOT NULL THEN
        UPDATE reservas SET estado = 'UTILIZADA' WHERE id_reserva = p_id_reserva;
    END IF;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_registrar_alquiler;
/
SHOW ERRORS
