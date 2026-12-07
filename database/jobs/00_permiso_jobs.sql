-- =============================================================================
-- 7f. TRABAJOS PROGRAMADOS - Paso previo: permiso para crear jobs
-- Autor: Daniel Acosta (100727738)
-- Ejecutar como: SYSTEM en FREEPDB1 (una sola vez), antes de 01_jobs.sql
-- =============================================================================

ALTER SESSION SET CONTAINER = FREEPDB1;

GRANT CREATE JOB TO rentcar;

-- Verificación
SELECT grantee, privilege
FROM dba_sys_privs
WHERE grantee = 'RENTCAR' AND privilege = 'CREATE JOB';
