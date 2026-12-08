CREATE OR REPLACE PROCEDURE sp_registrar_multa (
    p_id_alquiler IN  alquileres.id_alquiler%TYPE,
    p_motivo      IN  multas.motivo%TYPE,
    p_monto       IN  NUMBER,
    p_fecha       IN  DATE DEFAULT TRUNC(SYSDATE),
    p_id_multa    OUT multas.id_multa%TYPE
) AS
    v_estado alquileres.estado%TYPE;
BEGIN
    IF p_motivo IS NULL OR TRIM(p_motivo) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20070, 'Debe indicar el motivo de la multa.');
    END IF;
    IF p_monto IS NULL OR p_monto <= 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'El monto de la multa debe ser mayor que cero.');
    END IF;

    BEGIN
        SELECT estado INTO v_estado FROM alquileres WHERE id_alquiler = p_id_alquiler;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20072, 'El alquiler no existe.');
    END;
    IF v_estado = 'CANCELADO' THEN
        RAISE_APPLICATION_ERROR(-20073, 'No se pueden registrar multas en un alquiler cancelado.');
    END IF;

    INSERT INTO multas (id_alquiler, motivo, monto, fecha)
    VALUES (p_id_alquiler, p_motivo, p_monto, p_fecha)
    RETURNING id_multa INTO p_id_multa;

    COMMIT;
END sp_registrar_multa;
/
SHOW ERRORS
