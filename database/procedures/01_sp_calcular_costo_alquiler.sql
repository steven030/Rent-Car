CREATE OR REPLACE PROCEDURE sp_calcular_costo_alquiler (
    p_id_vehiculo  IN  vehiculos.id_vehiculo%TYPE,
    p_fecha_salida IN  DATE,
    p_fecha_fin    IN  DATE,
    p_seguros      IN  SYS.ODCINUMBERLIST DEFAULT NULL,
    p_costo        OUT NUMBER
) AS
    v_tarifa    categorias_vehiculo.tarifa_diaria%TYPE;
    v_dias      NUMBER;
    v_costo_seg NUMBER := 0;
    v_pedidos   NUMBER := 0;
    v_validos   NUMBER := 0;
BEGIN
    IF p_fecha_fin < p_fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20001, 'La fecha de fin no puede ser menor a la fecha de salida.');
    END IF;

    BEGIN
        SELECT c.tarifa_diaria INTO v_tarifa
          FROM vehiculos v
          JOIN categorias_vehiculo c ON c.id_categoria = v.id_categoria
         WHERE v.id_vehiculo = p_id_vehiculo;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002, 'El vehículo no existe o no tiene categoría asignada.');
    END;

    v_dias := GREATEST(TRUNC(p_fecha_fin) - TRUNC(p_fecha_salida), 1);

    IF p_seguros IS NOT NULL AND p_seguros.COUNT > 0 THEN
        SELECT COUNT(DISTINCT column_value) INTO v_pedidos FROM TABLE(p_seguros);

        SELECT COUNT(*), NVL(SUM(costo_diario), 0) INTO v_validos, v_costo_seg
          FROM seguros
         WHERE id_seguro IN (SELECT column_value FROM TABLE(p_seguros));

        IF v_validos <> v_pedidos THEN
            RAISE_APPLICATION_ERROR(-20003, 'Alguno de los seguros indicados no existe.');
        END IF;
    END IF;

    p_costo := v_dias * (v_tarifa + v_costo_seg);
END sp_calcular_costo_alquiler;
/
SHOW ERRORS
