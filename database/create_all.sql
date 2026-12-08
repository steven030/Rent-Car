SET ECHO ON
SET FEEDBACK ON
WHENEVER SQLERROR EXIT SQL.SQLCODE



PROMPT == Creando tablas ==

@tables/01_MetodosDePago.sql
@tables/02_Sucursales.sql
@tables/03_Clientes.sql
@tables/04_CategoriasDeVehiculos.sql
@tables/05_Seguros.sql
@tables/06_ProveedoresDeMantenimiento.sql
@tables/07_Empleados.sql
@tables/08_Vehiculos.sql
@tables/09_Reservas.sql
@tables/10_Alquileres.sql
@tables/11_Pagos.sql
@tables/12_Devoluciones.sql
@tables/13_Multas.sql
@tables/14_Alquiler_seguros.sql
@tables/15_Mantenimiento.sql

PROMPT == Creando claves primarias ==

@constraint/01_adding_primaryKeys.sql

PROMPT == Creando claves Foraneas ==

@constraint/02_adding_ForeignKeys.sql

PROMPT == Creando datos Default ==
@constraint/03_adding_defaultC.sql

PROMPT == Alterando columnas para valores unicos ==
@constraint/04_Unique_values.sql

PROMPT == Agregando constraint valores no nulos ==
@constraint/05_adding_not_null.sql

  
PROMPT == Creando Indices ==
@indices/01_indices.sql

PROMPT == Creando Checks == 
@check/01_adding_checks.sql


PROMPT == Creando las vistas ==
@views/Vistas_RentCar.sql


PROMPT == Realizando inserciones ==
@data/01_inserciones.sql

PROMPT == Creando procedimientos almacenados ==
@procedures/01_sp_calcular_costo_alquiler.sql
@procedures/02_sp_actualizar_estado_vehiculo.sql
@procedures/03_sp_registrar_reserva.sql
@procedures/04_sp_cancelar_reserva.sql
@procedures/05_sp_registrar_alquiler.sql
@procedures/06_sp_registrar_pago.sql
@procedures/07_sp_registrar_multa.sql
@procedures/08_sp_registrar_devolucion.sql
@procedures/09_sp_registrar_mantenimiento.sql
@procedures/10_sp_generar_reporte_sucursal.sql

PROMPT == Creando los triggers del negocio ==
@triggers/01_triggers.sql



PROMPT == Creando usuarios relevantes para el negocio ==
@users/01_usuarios.sql

PROMPT == creando sinonimos ==
@synonyms/01_sinonimos.sql

PROMPT == agregando permisos jobs ==
@jobs/00_permiso_jobs.sql

PROMPT == Creando jobs==
@jobs/01_jobs.sql
