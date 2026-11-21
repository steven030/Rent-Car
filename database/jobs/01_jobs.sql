-- =============================================================================
-- 7f. TRABAJOS PROGRAMADOS - Configuración de 3 jobs con DBMS_SCHEDULER
-- Autor: Daniel Acosta (100727738)
-- Ejecutar como: RENTCAR (requiere 00_permiso_jobs.sql)
--
--   Job                              Frecuencia               Qué hace
--   -------------------------------  -----------------------  ---------------------------------
--   JOB_CANCELAR_RESERVAS_VENCIDAS   Diario, 00:05            Cancela reservas cuya fecha de
--                                                             inicio pasó y nunca se usaron
--   JOB_MULTAS_POR_RETRASO           Diario, 01:00            Crea o actualiza la multa de los
--                                                             alquileres no devueltos a tiempo
--   JOB_ESTADISTICAS_RENTCAR         Domingos, 02:00          Recalcula estadísticas del esquema
--                                                             para que el optimizador use bien
--                                                             los índices
-- =============================================================================

-- Borrar los jobs si ya existen, para poder ejecutar el script varias veces
BEGIN
    FOR j IN (SELECT job_name FROM user_scheduler_jobs
              WHERE job_name IN ('JOB_CANCELAR_RESERVAS_VENCIDAS',
                                 'JOB_MULTAS_POR_RETRASO',
                                 'JOB_ESTADISTICAS_RENTCAR')) LOOP
        DBMS_SCHEDULER.DROP_JOB(job_name => j.job_name, force => TRUE);
    END LOOP;
END;
/

-- -----------------------------------------------------------------------------
-- JOB 1: Cancelar reservas vencidas
-- Una reserva PENDIENTE o CONFIRMADA cuya fecha de inicio ya pasó y que no se
-- convirtió en alquiler se marca como CANCELADA y el vehículo queda libre.
-- -----------------------------------------------------------------------------
BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        job_name        => 'JOB_CANCELAR_RESERVAS_VENCIDAS',
        job_type        => 'PLSQL_BLOCK',
        job_action      => q'[
            BEGIN
                UPDATE reservas r
                   SET r.estado = 'CANCELADA'
                 WHERE r.estado IN ('PENDIENTE', 'CONFIRMADA')
                   AND r.fecha_inicio < TRUNC(SYSDATE)
                   AND NOT EXISTS (SELECT 1 FROM alquileres a
                                    WHERE a.id_reserva = r.id_reserva);
                COMMIT;
            END;]',
        start_date      => SYSTIMESTAMP,
        repeat_interval => 'FREQ=DAILY; BYHOUR=0; BYMINUTE=5; BYSECOND=0',
        enabled         => TRUE,
        comments        => 'Cancela reservas vencidas que no se usaron');
END;
/

-- -----------------------------------------------------------------------------
-- JOB 2: Multas por retraso en la devolución
-- Para cada alquiler ACTIVO cuya fecha de devolución prevista ya pasó y que no
-- tiene devolución registrada, crea una multa de (días de retraso x tarifa
-- diaria de la categoría). Si la multa sin pagar ya existe, actualiza el monto.
-- -----------------------------------------------------------------------------
BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        job_name        => 'JOB_MULTAS_POR_RETRASO',
        job_type        => 'PLSQL_BLOCK',
        job_action      => q'[
            BEGIN
                MERGE INTO multas m
                USING (SELECT a.id_alquiler,
                              'Retraso en la devolucion del vehiculo' AS motivo,
                              (TRUNC(SYSDATE) - TRUNC(a.fecha_devolucion_prevista))
                                  * c.tarifa_diaria AS monto
                         FROM alquileres a
                         JOIN vehiculos v           ON v.id_vehiculo  = a.id_vehiculo
                         JOIN categorias_vehiculo c ON c.id_categoria = v.id_categoria
                        WHERE a.estado = 'ACTIVO'
                          AND a.fecha_devolucion_prevista < TRUNC(SYSDATE)
                          AND NOT EXISTS (SELECT 1 FROM devoluciones d
                                           WHERE d.id_alquiler = a.id_alquiler)) s
                   ON (m.id_alquiler = s.id_alquiler
                       AND m.motivo  = s.motivo
                       AND m.pagada  = 0)
                 WHEN MATCHED THEN
                      UPDATE SET m.monto = s.monto,
                                 m.fecha = TRUNC(SYSDATE)
                 WHEN NOT MATCHED THEN
                      INSERT (id_alquiler, motivo, monto, fecha, pagada)
                      VALUES (s.id_alquiler, s.motivo, s.monto, TRUNC(SYSDATE), 0);
                COMMIT;
            END;]',
        start_date      => SYSTIMESTAMP,
        repeat_interval => 'FREQ=DAILY; BYHOUR=1; BYMINUTE=0; BYSECOND=0',
        enabled         => TRUE,
        comments        => 'Genera o actualiza multas de alquileres con devolucion atrasada');
END;
/

-- -----------------------------------------------------------------------------
-- JOB 3: Estadísticas semanales del esquema
-- Recalcula las estadísticas de tablas e índices de RENTCAR para que el
-- optimizador de Oracle elija buenos planes de ejecución.
-- -----------------------------------------------------------------------------
BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        job_name        => 'JOB_ESTADISTICAS_RENTCAR',
        job_type        => 'PLSQL_BLOCK',
        job_action      => q'[
            BEGIN
                DBMS_STATS.GATHER_SCHEMA_STATS(ownname => 'RENTCAR', cascade => TRUE);
            END;]',
        start_date      => SYSTIMESTAMP,
        repeat_interval => 'FREQ=WEEKLY; BYDAY=SUN; BYHOUR=2; BYMINUTE=0; BYSECOND=0',
        enabled         => TRUE,
        comments        => 'Actualiza estadisticas de tablas e indices de RENTCAR');
END;
/

-- -----------------------------------------------------------------------------
-- Verificación
-- -----------------------------------------------------------------------------
SELECT job_name, enabled, state, repeat_interval,
       TO_CHAR(next_run_date, 'DD/MM/YYYY HH24:MI') AS proxima_ejecucion
FROM user_scheduler_jobs
ORDER BY job_name;

-- Ejecutar un job manualmente para probarlo (sin esperar el horario):
--   EXEC DBMS_SCHEDULER.RUN_JOB('JOB_CANCELAR_RESERVAS_VENCIDAS');
--   EXEC DBMS_SCHEDULER.RUN_JOB('JOB_MULTAS_POR_RETRASO');
--   EXEC DBMS_SCHEDULER.RUN_JOB('JOB_ESTADISTICAS_RENTCAR');
--
-- Historial de ejecuciones:
--   SELECT job_name, status, TO_CHAR(actual_start_date, 'DD/MM/YYYY HH24:MI') AS inicio
--   FROM user_scheduler_job_run_details ORDER BY actual_start_date DESC;
