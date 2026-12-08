CREATE OR REPLACE PROCEDURE sp_actualizar_estado_vehiculo (
    p_id_vehiculo IN vehiculos.id_vehiculo%TYPE,
    p_estado      IN vehiculos.estado%TYPE
) AS
    v_estado_actual vehiculos.estado%TYPE;
    v_nuevo         vehiculos.estado%TYPE := UPPER(TRIM(p_estado));
BEGIN
    IF v_nuevo NOT IN ('DISPONIBLE', 'ALQUILADO', 'MANTENIMIENTO', 'BAJA') THEN
        RAISE_APPLICATION_ERROR(-20080, 'Estado inválido: ' || p_estado);
    END IF;

    BEGIN
        SELECT estado INTO v_estado_actual
          FROM vehiculos WHERE id_vehiculo = p_id_vehiculo FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20081, 'El vehículo no existe.');
    END;

    IF v_estado_actual = 'BAJA' THEN
        RAISE_APPLICATION_ERROR(-20082, 'Un vehículo dado de baja no puede cambiar de estado.');
    END IF;

    IF v_estado_actual = 'ALQUILADO' THEN
        RAISE_APPLICATION_ERROR(-20083, 'El vehículo está alquilado; su estado cambia al registrar la devolución.');
    END IF;

    IF v_nuevo = 'ALQUILADO' THEN
        RAISE_APPLICATION_ERROR(-20084, 'El estado ALQUILADO se asigna al registrar un alquiler.');
    END IF;

    UPDATE vehiculos SET estado = v_nuevo WHERE id_vehiculo = p_id_vehiculo;
    COMMIT;
END sp_actualizar_estado_vehiculo;
/
SHOW ERRORS
