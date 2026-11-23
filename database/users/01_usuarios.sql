-- =============================================================================
-- 7a. USUARIOS - Creación de 3 usuarios del sistema Rent-Car
-- Autor: Daniel Acosta (100727738)
-- Ejecutar como: SYSTEM (o SYS) en FREEPDB1, después de crear las tablas
--                del esquema RENTCAR (create_all.sql)
--
--   Usuario        Perfil                     Permisos sobre RENTCAR
--   -------------  -------------------------  ----------------------------------
--   RC_ADMIN       Gerente / administrador    SELECT, INSERT, UPDATE, DELETE
--                                             en todas las tablas
--   RC_AGENTE      Agente de alquiler         SELECT en todo; INSERT/UPDATE en
--                                             las tablas de la operación diaria
--   RC_CONSULTA    Auditor / reportes         Solo SELECT
-- =============================================================================

ALTER SESSION SET CONTAINER = FREEPDB1;

-- Borrar los usuarios si ya existen, para poder ejecutar el script varias veces
BEGIN
    FOR u IN (SELECT username FROM dba_users
              WHERE username IN ('RC_ADMIN', 'RC_AGENTE', 'RC_CONSULTA')) LOOP
        EXECUTE IMMEDIATE 'DROP USER ' || u.username || ' CASCADE';
    END LOOP;
END;
/

-- -----------------------------------------------------------------------------
-- 1. Creación de los usuarios
-- -----------------------------------------------------------------------------
CREATE USER rc_admin    IDENTIFIED BY "Admin2026"    DEFAULT TABLESPACE users;
CREATE USER rc_agente   IDENTIFIED BY "Agente2026"   DEFAULT TABLESPACE users;
CREATE USER rc_consulta IDENTIFIED BY "Consulta2026" DEFAULT TABLESPACE users;

-- Los tres necesitan poder iniciar sesión
GRANT CREATE SESSION TO rc_admin, rc_agente, rc_consulta;

-- -----------------------------------------------------------------------------
-- 2. RC_ADMIN: control total de los datos (no puede cambiar la estructura)
-- -----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.metodos_pago              TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.sucursales                TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.clientes                  TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.categorias_vehiculo       TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.seguros                   TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.proveedores_mantenimiento TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.empleados                 TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.vehiculos                 TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.reservas                  TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.alquileres                TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.pagos                     TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.devoluciones              TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.multas                    TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.alquiler_seguro           TO rc_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON rentcar.mantenimientos            TO rc_admin;

-- -----------------------------------------------------------------------------
-- 3. RC_AGENTE: consulta catálogos y registra la operación diaria
-- -----------------------------------------------------------------------------
-- Catálogos: solo lectura
GRANT SELECT ON rentcar.metodos_pago              TO rc_agente;
GRANT SELECT ON rentcar.sucursales                TO rc_agente;
GRANT SELECT ON rentcar.categorias_vehiculo       TO rc_agente;
GRANT SELECT ON rentcar.seguros                   TO rc_agente;
GRANT SELECT ON rentcar.proveedores_mantenimiento TO rc_agente;
GRANT SELECT ON rentcar.empleados                 TO rc_agente;
GRANT SELECT ON rentcar.mantenimientos            TO rc_agente;

-- Vehículos: puede ver y actualizar solo el estado y el kilometraje
GRANT SELECT ON rentcar.vehiculos TO rc_agente;
GRANT UPDATE (estado, kilometraje) ON rentcar.vehiculos TO rc_agente;

-- Operación diaria: registrar y modificar (sin borrar)
GRANT SELECT, INSERT, UPDATE ON rentcar.clientes        TO rc_agente;
GRANT SELECT, INSERT, UPDATE ON rentcar.reservas        TO rc_agente;
GRANT SELECT, INSERT, UPDATE ON rentcar.alquileres      TO rc_agente;
GRANT SELECT, INSERT, UPDATE ON rentcar.alquiler_seguro TO rc_agente;
GRANT SELECT, INSERT, UPDATE ON rentcar.pagos           TO rc_agente;
GRANT SELECT, INSERT, UPDATE ON rentcar.devoluciones    TO rc_agente;
GRANT SELECT, INSERT, UPDATE ON rentcar.multas          TO rc_agente;

-- -----------------------------------------------------------------------------
-- 4. RC_CONSULTA: solo lectura de todas las tablas
-- -----------------------------------------------------------------------------
GRANT SELECT ON rentcar.metodos_pago              TO rc_consulta;
GRANT SELECT ON rentcar.sucursales                TO rc_consulta;
GRANT SELECT ON rentcar.clientes                  TO rc_consulta;
GRANT SELECT ON rentcar.categorias_vehiculo       TO rc_consulta;
GRANT SELECT ON rentcar.seguros                   TO rc_consulta;
GRANT SELECT ON rentcar.proveedores_mantenimiento TO rc_consulta;
GRANT SELECT ON rentcar.empleados                 TO rc_consulta;
GRANT SELECT ON rentcar.vehiculos                 TO rc_consulta;
GRANT SELECT ON rentcar.reservas                  TO rc_consulta;
GRANT SELECT ON rentcar.alquileres                TO rc_consulta;
GRANT SELECT ON rentcar.pagos                     TO rc_consulta;
GRANT SELECT ON rentcar.devoluciones              TO rc_consulta;
GRANT SELECT ON rentcar.multas                    TO rc_consulta;
GRANT SELECT ON rentcar.alquiler_seguro           TO rc_consulta;
GRANT SELECT ON rentcar.mantenimientos            TO rc_consulta;

-- -----------------------------------------------------------------------------
-- 5. Verificación
-- -----------------------------------------------------------------------------
SELECT username, account_status, default_tablespace, created
FROM dba_users
WHERE username IN ('RC_ADMIN', 'RC_AGENTE', 'RC_CONSULTA')
ORDER BY username;

SELECT grantee, table_name, LISTAGG(privilege, ', ') WITHIN GROUP (ORDER BY privilege) AS privilegios
FROM dba_tab_privs
WHERE owner = 'RENTCAR'
  AND grantee IN ('RC_ADMIN', 'RC_AGENTE', 'RC_CONSULTA')
GROUP BY grantee, table_name
ORDER BY grantee, table_name;
