CREATE OR REPLACE PROCEDURE sp_registrar_pago (
    p_id_alquiler    IN  alquileres.id_alquiler%TYPE,
    p_id_metodo_pago IN  metodos_pago.id_metodo_pago%TYPE,
    p_monto          IN  NUMBER,
    p_referencia     IN  pagos.referencia%TYPE DEFAULT NULL,
    p_id_pago        OUT pagos.id_pago%TYPE
) AS
    v_total     alquileres.total%TYPE;
    v_estado    alquileres.estado%TYPE;
    v_activo    metodos_pago.activo%TYPE;
    v_multas    NUMBER;
    v_pagado    NUMBER;
    v_saldo     NUMBER;
    v_restante  NUMBER;
BEGIN
    IF p_monto IS NULL OR p_monto <= 0 THEN
        RAISE_APPLICATION_ERROR(-20020, 'El monto debe ser mayor que cero.');
    END IF;

    BEGIN
        SELECT total, estado INTO v_total, v_estado
          FROM alquileres WHERE id_alquiler = p_id_alquiler FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20021, 'El alquiler no existe.');
    END;
    IF v_estado = 'CANCELADO' THEN
        RAISE_APPLICATION_ERROR(-20022, 'No se pueden registrar pagos en un alquiler cancelado.');
    END IF;

    BEGIN
        SELECT activo INTO v_activo
          FROM metodos_pago WHERE id_metodo_pago = p_id_metodo_pago;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20023, 'El método de pago no existe.');
    END;
    IF v_activo = 0 THEN
        RAISE_APPLICATION_ERROR(-20024, 'El método de pago ya no se acepta.');
    END IF;

    SELECT NVL(SUM(monto), 0) INTO v_multas FROM multas WHERE id_alquiler = p_id_alquiler;
    SELECT NVL(SUM(monto), 0) INTO v_pagado FROM pagos  WHERE id_alquiler = p_id_alquiler;
    v_saldo := v_total + v_multas - v_pagado;

    IF p_monto > v_saldo THEN
        RAISE_APPLICATION_ERROR(-20025, 'El monto excede el saldo pendiente (' || v_saldo || ').');
    END IF;

    INSERT INTO pagos (id_alquiler, id_metodo_pago, monto, referencia)
    VALUES (p_id_alquiler, p_id_metodo_pago, p_monto, p_referencia)
    RETURNING id_pago INTO p_id_pago;

    v_restante := GREATEST(v_pagado + p_monto - v_total, 0);
    FOR m IN (SELECT id_multa, monto FROM multas
               WHERE id_alquiler = p_id_alquiler
               ORDER BY fecha, id_multa) LOOP
        EXIT WHEN v_restante < m.monto;
        UPDATE multas SET pagada = 1 WHERE id_multa = m.id_multa;
        v_restante := v_restante - m.monto;
    END LOOP;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_registrar_pago;
/
SHOW ERRORS
