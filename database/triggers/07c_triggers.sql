-- Requerimiento 7c: Triggers de negocio sobre las 15 tablas base de RENTCAR

CREATE OR REPLACE TRIGGER trg_alquileres_validar
BEFORE INSERT OR UPDATE ON alquileres
FOR EACH ROW
DECLARE
  v_estado_vehiculo vehiculos.estado%TYPE;
  v_activos         NUMBER;
BEGIN
  IF :NEW.fecha_devolucion_prevista IS NOT NULL
     AND :NEW.fecha_salida IS NOT NULL
     AND :NEW.fecha_devolucion_prevista < :NEW.fecha_salida THEN
    RAISE_APPLICATION_ERROR(-20001, 'La fecha de devolucion prevista no puede ser anterior a la fecha de salida.');
  END IF;

  IF :NEW.total IS NOT NULL AND :NEW.total < 0 THEN
    RAISE_APPLICATION_ERROR(-20002, 'El total del alquiler no puede ser negativo.');
  END IF;

  SELECT estado
    INTO v_estado_vehiculo
    FROM vehiculos
   WHERE id_vehiculo = :NEW.id_vehiculo;

  IF INSERTING OR (UPDATING AND UPPER(NVL(:NEW.estado, 'ACTIVO')) IN ('ACTIVO', 'EN_CURSO')) THEN
    IF UPPER(v_estado_vehiculo) IN ('ALQUILADO', 'MANTENIMIENTO', 'FUERA_SERVICIO', 'NO_DISPONIBLE') THEN
      RAISE_APPLICATION_ERROR(-20003, 'El vehiculo seleccionado no esta disponible para alquiler (estado actual: ' || v_estado_vehiculo || ').');
    END IF;

    SELECT COUNT(*)
      INTO v_activos
      FROM alquileres
     WHERE id_vehiculo = :NEW.id_vehiculo
       AND UPPER(NVL(estado, 'ACTIVO')) IN ('ACTIVO', 'EN_CURSO')
       AND (:NEW.id_alquiler IS NULL OR id_alquiler <> :NEW.id_alquiler);

    IF v_activos > 0 THEN
      RAISE_APPLICATION_ERROR(-20004, 'El vehiculo ya tiene otro alquiler activo.');
    END IF;
  END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_devoluciones_vehiculo
AFTER INSERT ON devoluciones
FOR EACH ROW
DECLARE
  v_id_vehiculo alquileres.id_vehiculo%TYPE;
  v_id_proveedor mantenimientos.id_proveedor%TYPE;
  v_nuevo_estado vehiculos.estado%TYPE;
  v_es_dano      BOOLEAN := FALSE;
BEGIN
  SELECT id_vehiculo
    INTO v_id_vehiculo
    FROM alquileres
   WHERE id_alquiler = :NEW.id_alquiler;

  IF UPPER(NVL(:NEW.estado_vehiculo, '')) LIKE '%DANO%'
     OR UPPER(NVL(:NEW.estado_vehiculo, '')) LIKE '%DAÑO%'
     OR UPPER(NVL(:NEW.estado_vehiculo, '')) LIKE '%MANT%'
     OR UPPER(NVL(:NEW.estado_vehiculo, '')) LIKE '%MAL%' THEN
    v_es_dano := TRUE;
    v_nuevo_estado := 'MANTENIMIENTO';
  ELSE
    v_nuevo_estado := 'DISPONIBLE';
  END IF;

  UPDATE vehiculos
     SET estado = v_nuevo_estado,
         kilometraje = CASE
           WHEN :NEW.km_llegada IS NOT NULL AND :NEW.km_llegada > NVL(kilometraje, 0)
           THEN :NEW.km_llegada
           ELSE kilometraje
         END
   WHERE id_vehiculo = v_id_vehiculo;

  UPDATE alquileres
     SET estado = 'FINALIZADO'
   WHERE id_alquiler = :NEW.id_alquiler;

  IF v_es_dano THEN
    SELECT MIN(id_proveedor)
      INTO v_id_proveedor
      FROM proveedores_mantenimiento;

    IF v_id_proveedor IS NOT NULL THEN
      INSERT INTO mantenimientos (
        id_mantenimiento, id_vehiculo, id_proveedor,
        fecha, tipo, descripcion, costo, kilometraje
      ) VALUES (
        (SELECT NVL(MAX(id_mantenimiento), 0) + 1 FROM mantenimientos),
        v_id_vehiculo,
        v_id_proveedor,
        NVL(:NEW.fecha_devolucion, SYSDATE),
        'CORRECTIVO',
        NVL(:NEW.observaciones, 'Generado automaticamente por devolucion con novedad'),
        0,
        :NEW.km_llegada
      );
    END IF;
  END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_pagos_validar
BEFORE INSERT OR UPDATE ON pagos
FOR EACH ROW
DECLARE
  v_existe_alquiler NUMBER;
BEGIN
  IF :NEW.monto IS NULL OR :NEW.monto <= 0 THEN
    RAISE_APPLICATION_ERROR(-20005, 'El monto del pago debe ser mayor que cero.');
  END IF;

  SELECT COUNT(*)
    INTO v_existe_alquiler
    FROM alquileres
   WHERE id_alquiler = :NEW.id_alquiler;

  IF v_existe_alquiler = 0 THEN
    RAISE_APPLICATION_ERROR(-20006, 'No existe el alquiler asociado al pago.');
  END IF;
END;
/
