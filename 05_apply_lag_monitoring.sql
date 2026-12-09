
-- ============================================================
-- Script : 05_apply_lag_monitoring.sql
-- Purpose: Monitor Data Guard transport and apply lag
-- Database: Oracle 19c
-- Access  : Read-only
-- Run on  : Physical standby
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100

COLUMN NAME FORMAT A25
COLUMN VALUE FORMAT A35
COLUMN UNIT FORMAT A20
COLUMN TIME_COMPUTED FORMAT A25
COLUMN DATUM_TIME FORMAT A25

SELECT
    NAME,
    VALUE,
    UNIT,
    TIME_COMPUTED,
    DATUM_TIME
FROM
    V$DATAGUARD_STATS
WHERE
    NAME IN (
        'transport lag',
        'apply lag',
        'apply finish time'
    )
ORDER BY
    NAME;

PROMPT
PROMPT Data Guard lag monitoring completed.
