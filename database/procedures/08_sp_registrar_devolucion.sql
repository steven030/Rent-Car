CREATE OR REPLACE PROCEDURE sp_registrar_devolucion (
    p_id_alquiler       IN  alquileres.id_alquiler%TYPE,
    p_km_llegada        IN  devoluciones.km_llegada%TYPE,
    p_nivel_combustible IN  devoluciones.nivel_combustible%TYPE,
    p_estado_vehiculo   IN  devoluciones.estado_vehiculo%TYPE,
    p_observaciones     IN  devoluciones.observaciones%TYPE DEFAULT NULL,
    p_fecha_devolucion  IN  DATE DEFAULT SYSDATE,
    p_id_devolucion     OUT devoluciones.id_devolucion%TYPE
) AS
    c_motivo_retraso CONSTANT VARCHAR2(100) := 'Retraso en la devolucion del vehiculo';
    v_estado         alquileres.estado%TYPE;
    v_id_vehiculo    alquileres.id_vehiculo%TYPE;
    v_km_salida      alquileres.km_salida%TYPE;
    v_fecha_salida   alquileres.fecha_salida%TYPE;
    v_fecha_prevista alquileres.fecha_devolucion_prevista%TYPE;
    v_tarifa         categorias_vehiculo.tarifa_diaria%TYPE;
    v_dias_retraso   NUMBER;
BEGIN
    BEGIN
        SELECT estado, id_vehiculo, km_salida, fecha_salida, fecha_devolucion_prevista
          INTO v_estado, v_id_vehiculo, v_km_salida, v_fecha_salida, v_fecha_prevista
          FROM alquileres WHERE id_alquiler = p_id_alquiler FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20030, 'El alquiler no existe.');
    END;

    IF v_estado <> 'ACTIVO' THEN
        RAISE_APPLICATION_ERROR(-20031, 'El alquiler no está activo (estado: ' || v_estado || ').');
    END IF;
    IF p_km_llegada < v_km_salida THEN
        RAISE_APPLICATION_ERROR(-20032, 'El kilometraje de llegada no puede ser menor al de salida (' || v_km_salida || ').');
    END IF;
    IF TRUNC(p_fecha_devolucion) < TRUNC(v_fecha_salida) THEN
        RAISE_APPLICATION_ERROR(-20033, 'La fecha de devolución no puede ser anterior a la salida.');
    END IF;

    INSERT INTO devoluciones (id_alquiler, fecha_devolucion, km_llegada,
                              nivel_combustible, estado_vehiculo, observaciones)
    VALUES (p_id_alquiler, p_fecha_devolucion, p_km_llegada,
            p_nivel_combustible, p_estado_vehiculo, p_observaciones)
    RETURNING id_devolucion INTO p_id_devolucion;

    UPDATE alquileres SET estado = 'FINALIZADO' WHERE id_alquiler = p_id_alquiler;

    UPDATE vehiculos
       SET kilometraje = p_km_llegada,
           estado      = 'DISPONIBLE'
     WHERE id_vehiculo = v_id_vehiculo;

    v_dias_retraso := TRUNC(p_fecha_devolucion) - TRUNC(v_fecha_prevista);
    IF v_dias_retraso > 0 THEN
        SELECT c.tarifa_diaria INTO v_tarifa
          FROM vehiculos v
          JOIN categorias_vehiculo c ON c.id_categoria = v.id_categoria
         WHERE v.id_vehiculo = v_id_vehiculo;

        UPDATE multas
           SET monto = v_dias_retraso * v_tarifa,
               fecha = TRUNC(SYSDATE)
         WHERE id_alquiler = p_id_alquiler
           AND motivo = c_motivo_retraso
           AND pagada = 0;

        IF SQL%ROWCOUNT = 0 THEN
            INSERT INTO multas (id_alquiler, motivo, monto, fecha, pagada)
            VALUES (p_id_alquiler, c_motivo_retraso, v_dias_retraso * v_tarifa, TRUNC(SYSDATE), 0);
        END IF;
    END IF;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_registrar_devolucion;
/
SHOW ERRORS
