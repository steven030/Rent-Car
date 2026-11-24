CREATE OR REPLACE PROCEDURE sp_cancelar_reserva (
    p_id_reserva IN reservas.id_reserva%TYPE
) AS
    v_estado reservas.estado%TYPE;
BEGIN
    BEGIN
        SELECT estado INTO v_estado
          FROM reservas WHERE id_reserva = p_id_reserva FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20050, 'La reserva no existe.');
    END;

    IF v_estado NOT IN ('PENDIENTE', 'CONFIRMADA') THEN
        RAISE_APPLICATION_ERROR(-20051, 'No se puede cancelar una reserva en estado ' || v_estado || '.');
    END IF;

    UPDATE reservas SET estado = 'CANCELADA' WHERE id_reserva = p_id_reserva;
    COMMIT;
END sp_cancelar_reserva;
/
SHOW ERRORS
