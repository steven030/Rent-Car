-- Requerimiento 7g: Configuracion de PDB remota simulada y Database Link

-- =========================================================
-- BLOQUE 1: Ejecutar conectado como SYSDBA en CDB$ROOT
-- =========================================================
CREATE PLUGGABLE DATABASE REMOTAPDB
  ADMIN USER remoto_admin IDENTIFIED BY "RemotoPass29"
  ROLES = (DBA)
  FILE_NAME_CONVERT = ('/opt/oracle/oradata/FREE/pdbseed/', '/opt/oracle/oradata/FREE/REMOTAPDB/');

ALTER PLUGGABLE DATABASE REMOTAPDB OPEN;
ALTER PLUGGABLE DATABASE REMOTAPDB SAVE STATE;

ALTER SESSION SET CONTAINER = REMOTAPDB;

CREATE USER rentcar_remoto IDENTIFIED BY "RemotoUser29"
  DEFAULT TABLESPACE SYSAUX
  TEMPORARY TABLESPACE TEMP
  QUOTA UNLIMITED ON SYSAUX;

GRANT CONNECT, RESOURCE TO rentcar_remoto;

CREATE TABLE rentcar_remoto.sucursales_externas (
  id_sucursal NUMBER PRIMARY KEY,
  nombre_sucursal VARCHAR2(60),
  ciudad VARCHAR2(40)
);

INSERT INTO rentcar_remoto.sucursales_externas VALUES (1, 'Sucursal Norte Remota', 'Santo Domingo');
INSERT INTO rentcar_remoto.sucursales_externas VALUES (2, 'Sucursal Este Remota', 'Punta Cana');
COMMIT;

ALTER SESSION SET CONTAINER = CDB$ROOT;

-- =========================================================
-- BLOQUE 2: Ejecutar conectado como RENTCAR en FREEPDB1
-- =========================================================
CREATE DATABASE LINK dblink_remoto
  CONNECT TO rentcar_remoto IDENTIFIED BY "RemotoUser29"
  USING '(DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST=localhost)(PORT=1521))(CONNECT_DATA=(SERVICE_NAME=REMOTAPDB)))';

SELECT id_sucursal, nombre_sucursal, ciudad
FROM rentcar_remoto.sucursales_externas@dblink_remoto;