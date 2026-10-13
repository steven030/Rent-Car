# Sistema de Base de Datos Rent-a-Car

> **Sistema de gestión de base de datos para operaciones de alquiler de vehículos**

## Descripción
##

**Rent-a-Car Database System** es una solución de base de datos relacional diseñada para gestionar las operaciones principales de una empresa dedicada al alquiler de vehículos.

El proyecto está desarrollado utilizando **Oracle Database** y **Docker**, con los objetos de la base de datos organizados en scripts SQL independientes para facilitar su implementación, mantenimiento, control de versiones y desarrollo colaborativo.

El sistema permite gestionar el ciclo completo del proceso de alquiler, desde el registro de clientes y vehículos hasta las reservas, alquileres, pagos, devoluciones, mantenimientos y multas.

---

## Objetivos

Los principales objetivos del proyecto son:

- Diseñar una base de datos relacional normalizada.
- Garantizar la integridad y consistencia de los datos.
- Implementar relaciones mediante claves primarias y foráneas.
- Automatizar operaciones mediante secuencias y triggers.
- Implementar lógica de negocio mediante procedimientos y funciones PL/SQL.
- Facilitar el acceso a la información mediante vistas.
- Optimizar las consultas mediante índices.
- Proporcionar un entorno reproducible utilizando Docker.
- Facilitar el desarrollo colaborativo mediante Git y GitHub.

---

## Tecnologías utilizadas

| Tecnología | Propósito |
|---|---|
| **Oracle Database Free** | Sistema gestor de base de datos |
| **Docker** | Contenerización de la base de datos |
| **Docker Compose** | Configuración y administración del contenedor |
| **SQL** | Definición y manipulación de datos |
| **PL/SQL** | Procedimientos, funciones y triggers |
| **SQL Developer** | Administración y desarrollo de la base de datos |
| **Git / GitHub** | Control de versiones y trabajo colaborativo |

---

## Arquitectura

El proyecto separa la infraestructura de la implementación de la base de datos.

```text
                         ┌───────────────────────┐
                         │      Git / GitHub     │
                         │   Control de versión  │
                         └───────────┬───────────┘
                                     │
                                     ▼
                         ┌───────────────────────┐
                         │    Docker Compose     │
                         │     Infraestructura   │
                         └───────────┬───────────┘
                                     │
                                     ▼
                         ┌───────────────────────┐
                         │  Oracle Database Free  │
                         │       FREEPDB1         │
                         └───────────┬───────────┘
                                     │
             ┌───────────────────────┼───────────────────────┐
             ▼                       ▼                       ▼
       Tablas y datos          Lógica PL/SQL          Objetos BD
       Restricciones           Procedimientos          Vistas
       Secuencias              Funciones               Índices
                               Triggers
```

---

## Estructura del proyecto

```text
rent-a-car-db/
│
├── docker/
│   └── docker-compose.yml
│
├── database/
│   ├── 01_tables/
│   ├── 02_constraints/
│   ├── 03_sequences/
│   ├── 04_data/
│   ├── 05_views/
│   ├── 06_functions/
│   ├── 07_procedures/
│   ├── 08_triggers/
│   └── 09_indexes/
│
└── README.md
```

### Organización de la base de datos

| Directorio | Descripción |
|---|---|
| `01_tables` | Creación de las tablas |
| `02_constraints` | Claves primarias, claves foráneas, restricciones UNIQUE y CHECK |
| `03_sequences` | Secuencias de Oracle para la generación de identificadores |
| `04_data` | Datos iniciales y datos de prueba |
| `05_views` | Vistas de la base de datos |
| `06_functions` | Funciones PL/SQL |
| `07_procedures` | Procedimientos almacenados |
| `08_triggers` | Triggers y automatizaciones de la base de datos |
| `09_indexes` | Índices para optimización de consultas |

La numeración establece un orden lógico para la implementación de los objetos de la base de datos.

---

## Modelo de datos

La base de datos contempla las siguientes entidades principales:

- **Clientes**
- **Empleados**
- **Sucursales**
- **Categorías de vehículos**
- **Vehículos**
- **Reservas**
- **Alquileres**
- **Pagos**
- **Devoluciones**
- **Mantenimientos**
- **Multas**

### Relaciones principales

```text
CLIENTES
   │
   ├── RESERVAS
   │       │
   │       └── VEHÍCULOS
   │
   └── ALQUILERES
           │
           ├── PAGOS
           ├── DEVOLUCIONES
           └── MULTAS

VEHÍCULOS
   │
   ├── CATEGORÍAS_VEHÍCULO
   └── MANTENIMIENTOS

EMPLEADOS
   │
   └── SUCURSALES
```

---

## Entorno de base de datos

La base de datos Oracle se ejecuta dentro de un contenedor Docker.

### Parámetros de conexión

```text
Host:         localhost
Puerto:       1521
Service Name: FREEPDB1
```

Los datos de acceso dependerán de la configuración definida en `docker-compose.yml`.

Ejemplo de conexión desde SQL Developer:

```text
Usuario:      <USUARIO>
Contraseña:   <CONTRASEÑA>
Host:         localhost
Puerto:       1521
Service Name: FREEPDB1
```

---

## Instalación y ejecución

### Requisitos previos

Antes de ejecutar el proyecto, es necesario tener instalado:

- Docker Desktop
- Git
- Oracle SQL Developer o un cliente compatible con Oracle Database

---

### 1. Clonar el repositorio

```bash
git clone <URL_DEL_REPOSITORIO>
cd rent-a-car-db
```

---

### 2. Iniciar Oracle Database

Ingresar al directorio de Docker:

```bash
cd docker
```

Iniciar el contenedor:

```bash
docker compose up -d
```

Verificar que el contenedor esté ejecutándose:

```bash
docker ps
```

---

### 3. Conectarse a la base de datos

Desde SQL Developer, utilizar los parámetros de conexión definidos anteriormente.

Una vez establecida la conexión, los scripts ubicados en `database/` pueden ejecutarse siguiendo el orden establecido.

---

## Orden de implementación

Los scripts deben ejecutarse respetando el siguiente orden:

```text
01_tables
      │
      ▼
02_constraints
      │
      ▼
03_sequences
      │
      ▼
04_data
      │
      ▼
05_views
      │
      ▼
06_functions
      │
      ▼
07_procedures
      │
      ▼
08_triggers
      │
      ▼
09_indexes
```

Este orden permite respetar las dependencias existentes entre los diferentes objetos de la base de datos.

---

## Flujo de trabajo colaborativo

El proyecto utiliza **Git y GitHub** para gestionar los cambios realizados por los integrantes del equipo.

Cada integrante trabaja con su propia instancia local de Oracle Database utilizando Docker.

Flujo recomendado:

```bash
git pull
```

Realizar los cambios correspondientes en los scripts SQL.

Después:

```bash
git add .
git commit -m "Descripción del cambio"
git push
```

Los demás integrantes pueden obtener los cambios mediante:

```bash
git pull
```

### Importante

**Git no sincroniza la base de datos de Oracle ni el volumen de Docker.**

El repositorio contiene la configuración y los scripts necesarios para construir y mantener la base de datos. Cada integrante mantiene su propia instancia local de Oracle.

Esto permite que todos trabajen con la misma estructura de base de datos sin compartir directamente los archivos físicos de Oracle.

---

## Persistencia de datos

La base de datos utiliza un **volumen de Docker** para mantener la información almacenada aunque el contenedor sea detenido o recreado.

```text
┌─────────────────────┐
│   Docker Container  │
│                     │
│  Oracle Database    │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│    Docker Volume    │
│                     │
│ Datos persistentes  │
└─────────────────────┘
```

El volumen es local para cada integrante y **no debe ser incluido en el repositorio de GitHub**.

---

## Seguridad

Las credenciales de la base de datos no deben almacenarse directamente en archivos que sean compartidos públicamente.

Para el entorno local se recomienda utilizar variables de entorno o un archivo `.env`.

Ejemplo:

```text
ORACLE_PASSWORD=<CONTRASEÑA>
```

Los archivos que contengan información sensible deben agregarse al `.gitignore`.

---

## Buenas prácticas

Para mantener la consistencia del proyecto:

- Utilizar nombres descriptivos para tablas, columnas y objetos de base de datos.
- Mantener la estructura de directorios establecida.
- Mantener los scripts organizados según su responsabilidad.
- Probar los cambios antes de realizar `push`.
- Utilizar mensajes de commit descriptivos.
- Mantener la integridad referencial de la base de datos.
- Evitar almacenar credenciales en el repositorio.
- Coordinar los cambios que afecten estructuras utilizadas por otros integrantes.
- No subir archivos físicos del contenedor o del volumen de Oracle.

---

## Estado del proyecto

**Estado:** En desarrollo

El proyecto se encuentra en proceso de implementación y validación de los diferentes componentes de la base de datos.

---

## Proyecto académico

**Asignatura:** Bases de Datos II  
**Proyecto:** Sistema de Base de Datos Rent-a-Car  
**SGBD:** Oracle Database Free  
**Infraestructura:** Docker  
**Control de versiones:** Git / GitHub

---
## Colaboradores del proyecto
** Steven Nuñez - 100531173
** Jaime Gil - 100558955
** Marcos Pérez 100062769
** Maria Santos - 100105248
** Daniel Acosta  - 100727738
** Cristal Leidy Del Rosario - 100635951

## Licencia

Este proyecto fue desarrollado con fines **académicos**.
