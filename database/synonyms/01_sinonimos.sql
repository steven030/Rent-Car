-- =============================================================================
-- 7e. SINÓNIMOS - Creación de 3 sinónimos públicos
-- Autor: Daniel Acosta (100727738)
-- Ejecutar como: SYSTEM en FREEPDB1, después de 01_usuarios.sql
--
-- Los sinónimos públicos permiten que RC_ADMIN, RC_AGENTE y RC_CONSULTA
-- escriban "SELECT * FROM vehiculos" en lugar de "SELECT * FROM rentcar.vehiculos".
-- El sinónimo no da permisos: cada usuario solo ve lo que se le otorgó en 7a.
-- =============================================================================

ALTER SESSION SET CONTAINER = FREEPDB1;

-- 1. Flota de vehículos
CREATE OR REPLACE PUBLIC SYNONYM vehiculos  FOR rentcar.vehiculos;

-- 2. Clientes
CREATE OR REPLACE PUBLIC SYNONYM clientes   FOR rentcar.clientes;

-- 3. Alquileres
CREATE OR REPLACE PUBLIC SYNONYM alquileres FOR rentcar.alquileres;

-- Verificación
SELECT owner, synonym_name, table_owner, table_name
FROM dba_synonyms
WHERE table_owner = 'RENTCAR'
ORDER BY synonym_name;

-- Prueba (conectado como RC_CONSULTA):
--   SELECT placa, marca, modelo, estado FROM vehiculos;
--   SELECT nombre, apellido, correo FROM clientes;
--   SELECT id_alquiler, fecha_salida, total, estado FROM alquileres;

-- Para eliminarlos:
--   DROP PUBLIC SYNONYM vehiculos;
--   DROP PUBLIC SYNONYM clientes;
--   DROP PUBLIC SYNONYM alquileres;
