# Portafolio de Ingeniería y Administración de Bases de Datos (SQL Server)

Repositorio técnico orientado a demostrar competencias prácticas en arquitectura interna, modelado relacional, programación T-SQL, seguridad granular, continuidad operativa y optimización de rendimiento en **Microsoft SQL Server**.

---

##  Navegación Rápida por Módulos

Haz clic en cualquier módulo para explorar su documentación técnica, diagramas y scripts `.sql` ejecutables:

[![01 Arquitectura](https://img.shields.io/badge/01-Arquitectura_y_Motor-0078D4?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](./SQL_SERVER/01-arquitectura-y-motor)
[![02 Modelado](https://img.shields.io/badge/02-Modelado_y_DDL-2EA44F?style=for-the-badge&logo=databricks&logoColor=white)](./SQL_SERVER/02-modelado-y-ddl)
[![03 T-SQL](https://img.shields.io/badge/03-Consultas_y_T--SQL-D97706?style=for-the-badge&logo=codeforces&logoColor=white)](./SQL_SERVER/03-consultas-y-programacion)
[![04 Seguridad](https://img.shields.io/badge/04-Seguridad_y_Acceso-DC2626?style=for-the-badge&logo=shield&logoColor=white)](./SQL_SERVER/04-seguridad-y-acces)
[![05 Backups](https://img.shields.io/badge/05-Backups_y_Recuperación-7C3AED?style=for-the-badge&logo=icloud&logoColor=white)](./SQL_SERVER/05-backups-y-recuperacion)
[![06 Rendimiento](https://img.shields.io/badge/06-Rendimiento_y_Monitoreo-0891B2?style=for-the-badge&logo=speedtest&logoColor=white)](./SQL_SERVER/06-rendimiento-y-monitoreo)
[![07 Proyectos](https://img.shields.io/badge/07-Proyectos_Prácticos-111827?style=for-the-badge&logo=github&logoColor=white)](./SQL_SERVER/07-proyectos-practicos)

---

##  Resumen Ejecutivo del Repositorio

Cada carpeta contiene su guía conceptual (`README.md`) acompañada de scripts `.sql` probados y comentados:

| Módulo | Enfoque Técnico | Implementaciones y Scripts Clave |
| :--- | :--- | :--- |
| **[01. Arquitectura y Motor](./SQL_SERVER/01-arquitectura-y-motor)** | Funcionamiento interno (`SNI`, *Query Optimizer*, *Buffer Pool*, WAL, páginas de 8 KB y `tempdb`). | Configuración de bases de datos con *filegroups* y crecimiento controlado (`01_configuracion_bd_y_filegroups.sql`) e inspección de memoria con DMVs (`02_inspeccion_motor_y_memoria.sql`). |
| **[02. Modelado y DDL](./SQL_SERVER/02-modelado-y-ddl)** | Normalización (`1FN` a `3FN`), criterios de desnormalización e integridad referencial. | Diagramas Entidad-Relación (ERD) y scripts DDL (`CREATE`, `ALTER`, `PRIMARY/FOREIGN KEY`, `UNIQUE`, `CHECK`). |
| **[03. Consultas y T-SQL](./SQL_SERVER/03-consultas-y-programacion)** | Consultas analíticas y encapsulamiento de lógica de negocio transaccional. | Consultas con CTEs y *Window Functions*, además de *Views*, *Functions*, *Triggers* y *Stored Procedures* con manejo `TRY...CATCH`. |
| **[04. Seguridad y Acceso](./SQL_SERVER/04-seguridad-y-acceso)** | Principio de mínimo privilegio, aislamiento por esquemas y protección de datos sensibles. | Gestión de `LOGIN`, `USER` y `ROLE`, control DCL (`GRANT`/`DENY`), *Dynamic Data Masking* y **Row-Level Security (RLS)** (`PedidoRegional`). |
| **[05. Backups y Recuperación](./SQL_SERVER/05-backups-y-recuperacion)** | Estrategias de continuidad operativa, modelos de recuperación (`SIMPLE` vs `FULL`) y RPO/RTO. | Scripts de respaldo *Full*, *Differential*, *Transaction Log*, verificación (`RESTORE VERIFYONLY`) y comparativa On-Premise vs Azure SQL. |
| **[06. Rendimiento y Monitoreo](./SQL_SERVER/06-rendimiento-y-monitoreo)** | Diagnóstico de cuellos de botella, concurrencia, índices y estadísticas. | Detección de bloqueos y consultas costosas en caché, análisis de **Wait Stats**, **Query Store** y optimización de planes de ejecución. |
| **[07. Proyectos Prácticos](./SQL_SERVER/07-proyectos-practicos)** | Soluciones completas de extremo a extremo con modelado ERD, DDL y lógica de negocio. | **1. `DB_Textil`:** Gestión integral de abastecimiento, producción por tallas/SKU y ventas multi-tienda.<br>**2. `DB_Granja`:** Sistema de monitoreo y trazabilidad operativa agropecuaria. |

---

##  Por dónde empezar a revisar (Top 3 Destacados)

Si tienes menos de 3 minutos para evaluar este portafolio, te recomiendo revisar directamente estos tres casos prácticos:

1. **[Proyectos Prácticos Integrales (`DB_Textil` y `DB_Granja`)](/SQL_SERVER./07-proyectos-practicos/README.md)** — Modelado completo de negocio, diagramas ER y lógica operativa aplicada.
2. **[Seguridad a Nivel de Fila (Row-Level Security) y Roles](./SQL_SERVER/04-seguridad-y-acceso/README.md)** — Control de acceso granular para que cada usuario consulte únicamente los registros autorizados.
3. **[Diagnóstico con Wait Stats, Query Store y DMVs](./SQL_SERVER/06-rendimiento-y-monitoreo/README.md)** — Identificación de consultas con alto consumo de lecturas lógicas y tiempos de espera en el motor.

---

##  Estructura del Directorio

```text
SQL_SERVER/
├── 01-arquitectura-y-motor/       # Filegroups, almacenamiento físico e inspección de memoria (DMVs)
├── 02-modelado-y-ddl/             # Normalización 1FN-3FN, restricciones de integridad y diagramas ERD
├── 03-consultas-y-programacion/   # Consultas T-SQL avanzadas, vistas, funciones y procedimientos
├── 04-seguridad-y-acceso/         # Logins, roles personalizados, DCL y Row-Level Security (RLS)
├── 05-backups-y-recuperacion/     # Estrategias Full/Diff/Log, pruebas de Restore y modelos de recuperación
├── 06-rendimiento-y-monitoreo/    # Análisis de planes de ejecución, índices, Wait Stats y Query Store
├── 07-proyectos-practicos/        # Casos de estudio completos: DB_Textil y DB_Granja
└── README.md                      # Índice general del portafolio
