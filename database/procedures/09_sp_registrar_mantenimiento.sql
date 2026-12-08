CREATE OR REPLACE PROCEDURE sp_registrar_mantenimiento (
    p_id_vehiculo       IN  vehiculos.id_vehiculo%TYPE,
    p_id_proveedor      IN  proveedores_mantenimiento.id_proveedor%TYPE,
    p_tipo              IN  mantenimientos.tipo%TYPE,
    p_descripcion       IN  mantenimientos.descripcion%TYPE,
    p_costo             IN  NUMBER,
    p_kilometraje       IN  NUMBER,
    p_fecha             IN  DATE DEFAULT TRUNC(SYSDATE),
    p_id_mantenimiento  OUT mantenimientos.id_mantenimiento%TYPE
) AS
    v_tipo   mantenimientos.tipo%TYPE := UPPER(TRIM(p_tipo));
    v_estado vehiculos.estado%TYPE;
    v_km     vehiculos.kilometraje%TYPE;
    v_cnt    NUMBER;
BEGIN
    IF v_tipo NOT IN ('PREVENTIVO', 'CORRECTIVO') THEN
        RAISE_APPLICATION_ERROR(-20060, 'Tipo inválido: use PREVENTIVO o CORRECTIVO.');
    END IF;
    IF p_costo IS NULL OR p_costo < 0 THEN
        RAISE_APPLICATION_ERROR(-20061, 'El costo no puede ser negativo.');
    END IF;
    IF p_kilometraje IS NULL OR p_kilometraje < 0 THEN
        RAISE_APPLICATION_ERROR(-20062, 'El kilometraje no puede ser negativo.');
    END IF;

    SELECT COUNT(*) INTO v_cnt
      FROM proveedores_mantenimiento WHERE id_proveedor = p_id_proveedor;
    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20063, 'El proveedor no existe.');
    END IF;

    BEGIN
        SELECT estado, kilometraje INTO v_estado, v_km
          FROM vehiculos WHERE id_vehiculo = p_id_vehiculo FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20064, 'El vehículo no existe.');
    END;
    IF v_estado = 'ALQUILADO' THEN
        RAISE_APPLICATION_ERROR(-20065, 'El vehículo está alquilado; no se le puede registrar mantenimiento.');
    END IF;

    INSERT INTO mantenimientos (id_vehiculo, id_proveedor, fecha, tipo, descripcion, costo, kilometraje)
    VALUES (p_id_vehiculo, p_id_proveedor, p_fecha, v_tipo, p_descripcion, p_costo, p_kilometraje)
    RETURNING id_mantenimiento INTO p_id_mantenimiento;

    IF p_kilometraje > NVL(v_km, 0) THEN
        UPDATE vehiculos SET kilometraje = p_kilometraje WHERE id_vehiculo = p_id_vehiculo;
    END IF;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_registrar_mantenimiento;
/
SHOW ERRORS
