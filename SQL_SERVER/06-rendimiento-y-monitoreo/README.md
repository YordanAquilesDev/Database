[![Volver al Índice](https://img.shields.io/badge/⬅️_Volver_al_Índice_Principal-1F2937?style=for-the-badge)](../README.md)

# 03. Rendimiento y Monitoreo en SQL Server

Enfocarse en el rendimiento significa medir dónde se va el tiempo de ejecución, diagnosticar cuellos de botella en CPU, memoria, E/S o concurrencia, y validar con evidencia antes y después de optimizar.

---

##  Qué Monitorear y Por Qué Importa

* **Consultas costosas:** Una consulta con alto consumo de lecturas lógicas (*logical reads*) o CPU suele indicar falta de un índice adecuado, filtros no selectivos o funciones aplicadas sobre columnas indexadas.
* **Planes de ejecución:** Permiten contrastar lo que el optimizador estimó frente a lo que realmente ocurrió al ejecutar la consulta (*Estimated* vs. *Actual Execution Plan*).
* **Estadísticas e índices:** Estadísticas desactualizadas pueden llevar a planes subóptimos; índices duplicados o sin uso encarecen las escrituras (`INSERT`, `UPDATE`, `DELETE`).
* **Esperas y bloqueos (*Waits & Blocking*):** Muestran si una sesión está esperando disco (`PAGEIOLATCH_*`), memoria (`RESOURCE_SEMAPHORE`), CPU o el bloqueo de otra transacción (`LCK_M_*`).

---

## Diferencias Clave: Local / VM vs. Azure SQL Database

* **Instancia SQL Server / VM / Managed Instance:** Tienes acceso más amplio a vistas de instancia y configuración del servidor.
* **Azure SQL Database (PaaS):** Muchas métricas de rendimiento se consultan a nivel de base de datos (como `sys.dm_db_exec_query_stats`, `sys.dm_db_wait_stats` o *Query Store*), mientras que otras vistas a nivel de instancia/hardware pueden estar restringidas o abstraídas.

---

##  Contenido de Esta Carpeta

* `01_consultas_costosas_y_sesiones.sql` — Revisión de sesiones activas, bloqueos y consultas con mayor consumo acumulado.
* `02_indices_y_estadisticas.sql` — Diagnóstico de índices, fragmentación/uso y estado de estadísticas.
* `03_esperas_y_query_store.sql` — Principales esperas (*wait stats*) y apoyo con *Query Store* / planes de ejecución.
