-- ============================================================================
-- 03_esperas_y_query_store.sql
-- Propósito: Revisar las principales esperas (Wait Stats) para identificar
-- cuellos de botella generales y consultar el historial de rendimiento en
-- Query Store (cuando está habilitado en la base de datos).
-- ============================================================================

-- 1. Principales esperas acumuladas en la instancia (filtrando esperas benignas)
-- Ayuda a orientar el diagnóstico:
--   * CXPACKET / CXCONSUMER / SOS_SCHEDULER_YIELD -> Paralelismo / CPU
--   * PAGEIOLATCH_*                                -> Lectura/escritura de páginas en disco
--   * WRITELOG                                     -> Espera en escritura del Transaction Log
--   * LCK_M_*                                      -> Bloqueos entre transacciones
--   * RESOURCE_SEMAPHORE                           -> Espera de memoria para ordenar/hacer hash
WITH EsperasFiltradas AS (
    SELECT
        wait_type,
        waiting_tasks_count,
        wait_time_ms,
        signal_wait_time_ms,
        (wait_time_ms - signal_wait_time_ms) AS resource_wait_time_ms,
        100.0 * wait_time_ms / SUM(wait_time_ms) OVER () AS pct_total
    FROM sys.dm_os_wait_stats
    WHERE wait_type NOT IN (
        N'CLR_SEMAPHORE', N'LAZYWRITER_SLEEP', N'RESOURCE_QUEUE',
        N'SLEEP_TASK', N'SLEEP_SYSTEMTASK', N'SQLTRACE_BUFFER_FLUSH',
        N'WAITFOR', N'LOGMGR_QUEUE', N'CHECKPOINT_QUEUE',
        N'REQUEST_FOR_DEADLOCK_SEARCH', N'XE_TIMER_EVENT', N'XE_DISPATCHER_JOIN',
        N'XE_DISPATCHER_WAIT', N'BROKER_TO_FLUSH', N'BROKER_TASK_STOP',
        N'CLR_MANUAL_EVENT', N'CLR_AUTO_EVENT', N'DISPATCHER_QUEUE_SEMAPHORE',
        N'FT_IFTS_GC_WORKER', N'XE_LIVE_TARGET_TVF', N'SPACE_RESERVE_SMALL_ALLOCATIONS'
    )
      AND wait_time_ms > 0
)
SELECT TOP (15)
    wait_type AS tipo_espera,
    waiting_tasks_count AS tareas_espera,
    CAST(wait_time_ms / 1000.0 AS DECIMAL(12, 2)) AS espera_total_seg,
    CAST(signal_wait_time_ms / 1000.0 AS DECIMAL(12, 2)) AS espera_senal_cpu_seg,
    CAST(resource_wait_time_ms / 1000.0 AS DECIMAL(12, 2)) AS espera_recurso_seg,
    CAST(pct_total AS DECIMAL(6, 2)) AS pct_del_total
FROM EsperasFiltradas
ORDER BY wait_time_ms DESC;
GO

-- 2. Consultas con mayor duración promedio en Query Store (BD actual)
-- Nota: Requiere tener Query Store activado en la base de datos.
IF (SELECT actual_state FROM sys.database_query_store_options) <> 0
BEGIN
    SELECT TOP (15)
        qt.query_id,
        qsqt.query_sql_text AS texto_consulta,
        p.plan_id,
        rs.count_executions AS ejecuciones,
        CAST(rs.avg_duration / 1000.0 AS DECIMAL(12, 2)) AS prom_duracion_ms,
        CAST(rs.avg_cpu_time / 1000.0 AS DECIMAL(12, 2)) AS prom_cpu_ms,
        CAST(rs.avg_logical_io_reads AS DECIMAL(12, 2)) AS prom_lecturas_logicas
    FROM sys.query_store_query qt
    INNER JOIN sys.query_store_query_text qsqt
        ON qt.query_text_id = qsqt.query_text_id
    INNER JOIN sys.query_store_plan p
        ON qt.query_id = p.query_id
    INNER JOIN sys.query_store_runtime_stats rs
        ON p.plan_id = rs.plan_id
    ORDER BY rs.avg_duration DESC;
END
ELSE
BEGIN
    PRINT 'Query Store no está habilitado en la base de datos actual.';
END;
GO
