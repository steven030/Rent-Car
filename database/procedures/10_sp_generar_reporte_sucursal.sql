CREATE OR REPLACE PROCEDURE sp_generar_reporte_sucursal (
    p_id_sucursal IN  sucursales.id_sucursal%TYPE,
    p_fecha_ini   IN  DATE,
    p_fecha_fin   IN  DATE,
    p_resultado   OUT SYS_REFCURSOR
) AS
    v_cnt NUMBER;
BEGIN
    IF p_fecha_fin < p_fecha_ini THEN
        RAISE_APPLICATION_ERROR(-20090, 'La fecha final no puede ser menor a la inicial.');
    END IF;

    SELECT COUNT(*) INTO v_cnt FROM sucursales WHERE id_sucursal = p_id_sucursal;
    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20091, 'La sucursal no existe.');
    END IF;

    OPEN p_resultado FOR
        SELECT s.nombre AS sucursal,
               (SELECT COUNT(*)
                  FROM alquileres a
                  JOIN empleados e ON e.id_empleado = a.id_empleado
                 WHERE e.id_sucursal = s.id_sucursal
                   AND a.estado <> 'CANCELADO'
                   AND a.fecha_salida >= TRUNC(p_fecha_ini)
                   AND a.fecha_salida <  TRUNC(p_fecha_fin) + 1) AS total_alquileres,
               (SELECT NVL(SUM(a.total), 0)
                  FROM alquileres a
                  JOIN empleados e ON e.id_empleado = a.id_empleado
                 WHERE e.id_sucursal = s.id_sucursal
                   AND a.estado <> 'CANCELADO'
                   AND a.fecha_salida >= TRUNC(p_fecha_ini)
                   AND a.fecha_salida <  TRUNC(p_fecha_fin) + 1) AS monto_alquileres,
               (SELECT NVL(SUM(m.monto), 0)
                  FROM multas m
                  JOIN alquileres a ON a.id_alquiler = m.id_alquiler
                  JOIN empleados e  ON e.id_empleado = a.id_empleado
                 WHERE e.id_sucursal = s.id_sucursal
                   AND m.fecha >= TRUNC(p_fecha_ini)
                   AND m.fecha <  TRUNC(p_fecha_fin) + 1) AS monto_multas,
               (SELECT NVL(SUM(p.monto), 0)
                  FROM pagos p
                  JOIN alquileres a ON a.id_alquiler = p.id_alquiler
                  JOIN empleados e  ON e.id_empleado = a.id_empleado
                 WHERE e.id_sucursal = s.id_sucursal
                   AND p.fecha_pago >= TRUNC(p_fecha_ini)
                   AND p.fecha_pago <  TRUNC(p_fecha_fin) + 1) AS ingresos_cobrados
          FROM sucursales s
         WHERE s.id_sucursal = p_id_sucursal;
END sp_generar_reporte_sucursal;
/
SHOW ERRORS
