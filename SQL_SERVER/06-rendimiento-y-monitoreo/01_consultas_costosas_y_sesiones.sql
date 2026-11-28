-- ============================================================================
-- 01_consultas_costosas_y_sesiones.sql
-- Propósito: Detectar bloqueos activos y las consultas con mayor consumo
-- de CPU o lecturas lógicas en la caché de planes.
-- ============================================================================

-- 1. Sesiones activas y posibles bloqueos
SELECT
    s.session_id,
    r.blocking_session_id AS bloqueada_por,
    s.login_name,
    DB_NAME(r.database_id) AS base_datos,
    r.status,
    r.wait_type,
    r.wait_time AS tiempo_espera_ms,
    r.cpu_time AS cpu_ms,
    r.logical_reads AS lecturas_logicas,
    SUBSTRING(
        st.text,
        (r.statement_start_offset / 2) + 1,
        (
            (CASE r.statement_end_offset
                WHEN -1 THEN DATALENGTH(st.text)
                ELSE r.statement_end_offset
            END - r.statement_start_offset) / 2
        ) + 1
    ) AS texto_consulta_actual
FROM sys.dm_exec_sessions s
INNER JOIN sys.dm_exec_requests r
    ON s.session_id = r.session_id
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) st
WHERE s.is_user_process = 1
  AND s.session_id <> @@SPID
ORDER BY r.logical_reads DESC;
GO

-- 2. Top 10 consultas por lecturas lógicas acumuladas
SELECT TOP (10)
    DB_NAME(st.dbid) AS base_datos,
    qs.execution_count AS ejecuciones,
    qs.total_logical_reads / NULLIF(qs.execution_count, 0) AS prom_lecturas_logicas,
    qs.total_worker_time / 1000.0 / NULLIF(qs.execution_count, 0) AS prom_cpu_ms,
    qs.total_elapsed_time / 1000.0 / NULLIF(qs.execution_count, 0) AS prom_duracion_ms,
    SUBSTRING(
        st.text,
        (qs.statement_start_offset / 2) + 1,
        (
            (CASE qs.statement_end_offset
                WHEN -1 THEN DATALENGTH(st.text)
                ELSE qs.statement_end_offset
            END - qs.statement_start_offset) / 2
        ) + 1
    ) AS consulta_sql
FROM sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) st
WHERE st.text IS NOT NULL
ORDER BY prom_lecturas_logicas DESC;
GO
