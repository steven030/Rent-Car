# Caribe Rent Car - Base de datos Oracle

Base de datos relacional del sistema de alquiler de vehículos de Caribe Rent Car, S.R.L. Proyecto del Grupo 04 para la asignatura **Base de Datos II (INF5200-1)**, Facultad de Ciencias, UASD.

El repositorio contiene los scripts SQL de cada objeto de la base de datos, la configuración de Docker para levantar Oracle, los datos de ejemplo y la documentación (diagramas y diccionario de datos).

**Estado:** en desarrollo.

---

## Contenido

1. [Qué incluye](#qué-incluye)
2. [Tecnologías](#tecnologías)
3. [Estructura del repositorio](#estructura-del-repositorio)
4. [Modelo de datos](#modelo-de-datos)
5. [Instalación](#instalación)
6. [Orden de ejecución](#orden-de-ejecución)
7. [Usuarios y permisos](#usuarios-y-permisos)
8. [Vistas y consultas](#vistas-y-consultas)
9. [Trabajos programados](#trabajos-programados)
10. [Verificación](#verificación)
11. [Limitaciones conocidas](#limitaciones-conocidas)
12. [Trabajo en equipo](#trabajo-en-equipo)
13. [Integrantes](#integrantes)

---

## Qué incluye

| Objeto | Cantidad |
|---|---|
| Tablas | 15 |
| Claves primarias | 15 |
| Claves foráneas | 17 |
| Restricciones UNIQUE | 9 |
| Restricciones CHECK | 19 |
| Valores DEFAULT | 8 |
| Columnas NOT NULL (sin contar claves primarias) | 61 |
| Índices | 16 |
| Vistas | 3 |
| Usuarios adicionales | 3 |
| Sinónimos públicos | 3 |
| Jobs (DBMS_SCHEDULER) | 3 |
| Registros de ejemplo | 145 |

Los identificadores se generan con columnas `IDENTITY` de Oracle. El proyecto no usa secuencias, funciones, procedimientos almacenados ni triggers. La lógica automática está en los jobs.

---

## Tecnologías

| Tecnología | Uso |
|---|---|
| Oracle Database Free (imagen `free:latest-lite`, PDB `FREEPDB1`) | Sistema gestor |
| Docker y Docker Compose | Ejecutar Oracle en un contenedor |
| SQL y PL/SQL | Scripts y bloques de los jobs |
| Oracle SQL Developer | Ejecutar los scripts |
| Git y GitHub | Control de versiones |

---

## Estructura del repositorio

```text
Rent-Car/
├── .env.example            Plantilla de variables de entorno (copiar a .env)
├── docker/
│   ├── docker-compose.yml
│   └── manual de instalacion del docker.txt
├── database/
│   ├── create_all.sql      Ejecuta todos los scripts en orden
│   ├── create_user.sql     Permisos para el usuario RENTCAR
│   ├── drop-tables.sql     Borra todas las tablas del esquema
│   ├── Verificacion.sql    Cuenta los objetos creados
│   ├── DB_Error.log        Registro de errores de ejecuciones anteriores
│   ├── startup/            Script que Oracle ejecuta al arrancar el contenedor
│   ├── tables/             01 a 15: una tabla por archivo
│   ├── constraint/         Claves primarias, foráneas, DEFAULT, UNIQUE y NOT NULL
│   ├── check/              Restricciones CHECK
│   ├── indices/            Índices
│   ├── views/              Vistas
│   ├── data/               Datos de ejemplo
│   ├── users/              Usuarios del sistema y sus permisos
│   ├── synonyms/           Sinónimos públicos
│   ├── jobs/               Permiso y trabajos programados
│   └── Queries/            Consultas relevantes para el negocio
├── docs/
│   ├── Diagrama de flujo de datos Rent Car.drawio.svg
│   ├── Diagrama Relacional RentCar.svg            Modelo conceptual
│   ├── Diagramas Entidad-Relacion RentCar.svg     Modelo lógico
│   ├── diccionario_relaciones_er.xlsx             Diccionario lógico y físico
│   ├── datos_ejemplo_rentcar.xlsx                 Origen de los datos de ejemplo
│   ├── Vistas info.txt
│   └── Trabajo_Caribe_Rent_Car_APA7.docx          Primera entrega del proyecto
└── README.md
```

---

## Modelo de datos

El alquiler es la entidad central. Se relaciona con el cliente, el vehículo, el empleado que lo registra y, de forma opcional, con la reserva de origen. De él dependen los pagos, la devolución, las multas y los seguros contratados.

| Grupo | Tablas |
|---|---|
| Estructura | `sucursales`, `empleados` |
| Clientes | `clientes` |
| Flota | `categorias_vehiculo`, `vehiculos` |
| Mantenimiento | `proveedores_mantenimiento`, `mantenimientos` |
| Operación | `reservas`, `alquileres`, `devoluciones`, `multas`, `seguros`, `alquiler_seguro` |
| Cobros | `metodos_pago`, `pagos` |

Reglas principales:

- Una reserva origina como máximo un alquiler (`UNIQUE` en `alquileres.id_reserva`). Un alquiler puede ser directo, sin reserva.
- Un alquiler tiene una sola devolución (`UNIQUE` en `devoluciones.id_alquiler`).
- La relación entre alquileres y seguros se resuelve con `alquiler_seguro`, que tiene clave primaria compuesta.
- Los estados se guardan **en mayúsculas**:
  - Vehículos: `DISPONIBLE`, `ALQUILADO`, `MANTENIMIENTO`, `BAJA`
  - Reservas: `PENDIENTE`, `CONFIRMADA`, `CANCELADA`, `UTILIZADA`
  - Alquileres: `ACTIVO`, `FINALIZADO`, `CANCELADO`
  - Mantenimientos (tipo): `PREVENTIVO`, `CORRECTIVO`

Los diagramas y el diccionario de datos están en `docs/`.

---

## Instalación

### Requisitos

- Docker Desktop
- Git
- Oracle SQL Developer

### Pasos

1. Clonar el repositorio.
2. Copiar `.env.example` a `.env` y escribir la contraseña de Oracle en `ORACLE_PASSWORD`. El archivo `.env` está en `.gitignore` y no debe subirse al repositorio.
3. Desde la carpeta `docker`, levantar el contenedor:

   ```bash
   docker compose --env-file ../.env -f docker-compose.yml up -d
   ```

4. Verificar que el contenedor está activo y esperar unos 4 minutos a que la base de datos termine de arrancar:

   ```bash
   docker ps
   docker logs --tail 20 rent-a-car-oracle
   ```

5. En SQL Developer, crear una conexión con estos datos:

   | Campo | Valor |
   |---|---|
   | Nombre | Caribe rent car |
   | Usuario | `sys` |
   | Contraseña | la definida en `.env` |
   | Rol | `SYSDBA` |
   | Host | `localhost` |
   | Puerto | `1522` |
   | Service name | `FREEPDB1` |

6. Ejecutar `database/create_user.sql` como script con esa conexión.
7. Editar la conexión: usuario `rentcar`, rol por defecto.
8. Ejecutar `database/create_all.sql` y después `database/Verificacion.sql`.

> El puerto 1521 del contenedor se publica como **1522** en el equipo para no chocar con otra instalación de Oracle.

### Volver a empezar

Para borrar las tablas y cargar todo de nuevo, ejecutar `database/drop-tables.sql` como `rentcar` y luego `create_all.sql`.

---

## Orden de ejecución

`create_all.sql` ejecuta los scripts en este orden. Las dependencias entre objetos obligan a respetarlo.

| Paso | Script | Contenido |
|---|---|---|
| 1 | `tables/01` a `15` | Tablas |
| 2 | `constraint/01_adding_primaryKeys.sql` | Claves primarias |
| 3 | `constraint/02_adding_ForeignKeys.sql` | Claves foráneas |
| 4 | `constraint/03_adding_defaultC.sql` | Valores por defecto |
| 5 | `constraint/04_Unique_values.sql` | Restricciones UNIQUE |
| 6 | `constraint/05_adding_not_null.sql` | Restricciones NOT NULL |
| 7 | `indices/01_indices.sql` | Índices |
| 8 | `check/01_adding_checks.sql` | Restricciones CHECK |
| 9 | `views/Vistas_RentCar.sql` | Vistas |
| 10 | `data/01_inserciones.sql` | Datos de ejemplo |
| 11 | `users/01_usuarios.sql` | Usuarios y permisos (requiere SYSTEM) |
| 12 | `synonyms/01_sinonimos.sql` | Sinónimos públicos (requiere SYSTEM) |
| 13 | `jobs/00_permiso_jobs.sql` | Permiso `CREATE JOB` (requiere SYSTEM) |
| 14 | `jobs/01_jobs.sql` | Jobs (como `rentcar`) |

Los pasos 11 a 13 necesitan privilegios de administrador. Si `create_all.sql` se ejecuta como `rentcar`, esos pasos pueden fallar y deben correrse aparte con SYSTEM.

---

## Usuarios y permisos

Además del dueño del esquema (`RENTCAR`) hay tres usuarios, creados en `users/01_usuarios.sql`. Las contraseñas se definen en ese script y deben cambiarse fuera de un entorno de pruebas.

| Usuario | Perfil | Permisos |
|---|---|---|
| `RC_ADMIN` | Gerente o administrador | SELECT, INSERT, UPDATE y DELETE en las 15 tablas. No cambia la estructura. |
| `RC_AGENTE` | Agente de alquiler | Lectura de catálogos. En `vehiculos` solo actualiza `estado` y `kilometraje`. SELECT, INSERT y UPDATE (sin borrar) en clientes, reservas, alquileres, seguros contratados, pagos, devoluciones y multas. |
| `RC_CONSULTA` | Auditor o reportes | Solo SELECT. |

Los sinónimos públicos `vehiculos`, `clientes` y `alquileres` permiten consultar sin escribir el prefijo `rentcar.`. Un sinónimo no da permisos: cada usuario ve solo lo que se le otorgó.

---

## Vistas y consultas

| Vista | Qué muestra |
|---|---|
| `VW_VEHICULOS_LISTOS` | Vehículos con estado `DISPONIBLE`, con categoría, tarifa y sucursal |
| `VW_ALQUILERES_ACTIVOS` | Alquileres con estado `ACTIVO`, cliente, empleado, días transcurridos y días para la devolución |
| `VW_RENTABILIDAD_VEHICULOS` | Por vehículo: cantidad de alquileres, ingresos, costo de mantenimiento y resultado operativo |

La carpeta `database/Queries/` incluye 11 consultas para el negocio: vehículos disponibles y más alquilados, alquileres activos y vencidos, ingresos por mes, clientes frecuentes, gasto de mantenimiento, multas pendientes, ingresos por método de pago, desempeño por sucursal y rentabilidad por vehículo.

`VW_VEHICULOS_LISTOS` se basa en el campo `estado` y no revisa si el vehículo tiene una reserva en esas fechas.

---

## Trabajos programados

Definidos en `jobs/01_jobs.sql` con `DBMS_SCHEDULER`. Para ejecutarlos a mano: `EXEC DBMS_SCHEDULER.RUN_JOB('NOMBRE_DEL_JOB');`

| Job | Frecuencia | Qué hace |
|---|---|---|
| `JOB_CANCELAR_RESERVAS_VENCIDAS` | Diario, 00:05 | Cancela las reservas `PENDIENTE` o `CONFIRMADA` cuya fecha de inicio pasó y que no se convirtieron en alquiler |
| `JOB_MULTAS_POR_RETRASO` | Diario, 01:00 | Crea o actualiza la multa de los alquileres activos sin devolución y con fecha prevista vencida (días de retraso por la tarifa diaria de la categoría) |
| `JOB_ESTADISTICAS_RENTCAR` | Domingos, 02:00 | Recalcula las estadísticas del esquema |

---

## Verificación

`database/Verificacion.sql` cuenta tablas, claves primarias, claves foráneas, UNIQUE, CHECK e índices propios. Valores esperados tras ejecutar `create_all.sql` completo: 15 tablas, 15 claves primarias, 17 claves foráneas, 9 UNIQUE y 16 índices.

Con los datos de ejemplo, además:

```sql
SELECT COUNT(*) FROM VW_VEHICULOS_LISTOS;     -- 10
SELECT COUNT(*) FROM VW_ALQUILERES_ACTIVOS;   -- 3
```

Si hay errores al ejecutar, `DB_Error.log` guarda la salida de ejecuciones anteriores como referencia.

---

## Limitaciones conocidas

- El estado del vehículo no cambia automáticamente al crear un alquiler o registrar una devolución. Lo actualiza el agente (por eso tiene permiso `UPDATE` sobre esa columna).
- El total del alquiler se escribe al registrarlo. No se calcula a partir de tarifa, días y seguros.
- El job de multas calcula el monto sin tope. Un alquiler con muchos días de atraso puede generar multas muy altas.
- Los pagos no se validan contra el total del alquiler.
- Los datos de ejemplo son ficticios.
- El rol `DBA` que recibe `RENTCAR` en `startup/create_user.sql` es práctico para desarrollo, pero demasiado amplio para un entorno real.

---

## Trabajo en equipo

El repositorio usa la rama `main`, la rama `Desarrollo` y ramas personales por integrante. Flujo básico:

```bash
git pull
# cambios en los scripts
git add .
git commit -m "Descripción del cambio"
git push
```

Git sincroniza los scripts, **no la base de datos**. Cada integrante trabaja con su propio contenedor y su propio volumen de Docker, y cuando cambia un script los demás deben volver a ejecutarlo en su instancia. El volumen y el archivo `.env` no deben subirse al repositorio.

---

## Integrantes

| Nombre | Matrícula |
|---|---|
| Steven Nuñez | 100531173 |
| Jaime Gil | 100558955 |
| Marcos Pérez | 100062769 |
| Maria Santos | 100105248 |
| Daniel Acosta | 100727738 |
| Cristal Leidy Del Rosario | 100635951 |

Proyecto con fines académicos. Profesor: José Manuel Amado.