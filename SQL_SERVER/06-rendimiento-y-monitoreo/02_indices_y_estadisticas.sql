-- ============================================================================
-- 02_indices_y_estadisticas.sql
-- Propósito: Inspeccionar el uso de índices, detectar posibles índices
-- faltantes y revisar el estado de actualización de las estadísticas.
-- Nota: Ejecutar en el contexto de la base de datos de trabajo (ej. USE DB_Textil;).
-- ============================================================================

-- 1. Uso de índices en la base de datos actual (lecturas vs. escrituras)
-- Ayuda a detectar índices muy consultados o índices que solo acumulan costo
-- de escritura (user_updates) sin apenas lecturas (user_seeks / user_scans).
SELECT
    OBJECT_SCHEMA_NAME(i.object_id) AS esquema,
    OBJECT_NAME(i.object_id) AS tabla,
    i.name AS nombre_indice,
    i.type_desc AS tipo_indice,
    ISNULL(s.user_seeks, 0) AS busquedas_seek,
    ISNULL(s.user_scans, 0) AS escaneos_scan,
    ISNULL(s.user_lookups, 0) AS lookups,
    ISNULL(s.user_updates, 0) AS escrituras_actualizaciones,
    s.last_user_seek AS ultima_busqueda,
    s.last_user_scan AS ultimo_escaneo
FROM sys.indexes i
INNER JOIN sys.objects o
    ON i.object_id = o.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
    ON i.object_id = s.object_id
   AND i.index_id = s.index_id
   AND s.database_id = DB_ID()
WHERE o.type = 'U' -- Solo tablas de usuario
  AND i.index_id > 0 -- Excluye heaps sin índice
ORDER BY (ISNULL(s.user_seeks, 0) + ISNULL(s.user_scans, 0)) DESC;
GO

-- 2. Sugerencias de índices faltantes (Missing Indexes)
-- OJO: Son sugerencias del optimizador, no una regla automática.
-- Valida siempre columnas de igualdad, desigualdad, INCLUDE y costo de escritura.
SELECT TOP (15)
    DB_NAME(mid.database_id) AS base_datos,
    OBJECT_NAME(mid.object_id, mid.database_id) AS tabla,
    ROUND(migs.avg_total_user_cost * (migs.avg_user_impact / 100.0) * (migs.user_seeks + migs.user_scans), 2) AS puntaje_mejora_estimado,
    migs.avg_user_impact AS porcentaje_mejora_estimado,
    migs.user_seeks AS busquedas,
    migs.user_scans AS escaneos,
    mid.equality_columns AS columnas_igualdad,
    mid.inequality_columns AS columnas_desigualdad,
    mid.included_columns AS columnas_incluidas
FROM sys.dm_db_missing_index_groups mig
INNER JOIN sys.dm_db_missing_index_group_stats migs
    ON mig.index_group_handle = migs.group_handle
INNER JOIN sys.dm_db_missing_index_details mid
    ON mig.index_handle = mid.index_handle
WHERE mid.database_id = DB_ID()
ORDER BY puntaje_mejora_estimado DESC;
GO

-- 3. Estado de las estadísticas y filas modificadas desde la última actualización
-- Clave para saber si el optimizador está estimando con datos viejos.
SELECT
    OBJECT_SCHEMA_NAME(s.object_id) AS esquema,
    OBJECT_NAME(s.object_id) AS tabla,
    s.name AS nombre_estadistica,
    STATS_DATE(s.object_id, s.stats_id) AS fecha_ultima_actualizacion,
    sp.rows AS filas_muestreadas_o_totales,
    sp.modification_counter AS modificaciones_desde_actualizacion,
    CAST(
        100.0 * sp.modification_counter / NULLIF(sp.rows, 0)
        AS DECIMAL(10, 2)
    ) AS pct_modificado
FROM sys.stats s
INNER JOIN sys.objects o
    ON s.object_id = o.object_id
CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) sp
WHERE o.type = 'U'
  AND sp.modification_counter > 0
ORDER BY sp.modification_counter DESC;
GO
