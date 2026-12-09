
-- ============================================================
-- Script : 07_standby_apply_processes.sql
-- Purpose: Review managed recovery and apply processes
-- Database: Oracle 19c
-- Access  : Read-only
-- Run on  : Physical standby
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100

COLUMN PROCESS FORMAT A15
COLUMN STATUS FORMAT A25
COLUMN CLIENT_PROCESS FORMAT A20
COLUMN THREAD# FORMAT 999
COLUMN SEQUENCE# FORMAT 99999999
COLUMN BLOCK# FORMAT 999999999

SELECT
    PROCESS,
    STATUS,
    CLIENT_PROCESS,
    THREAD#,
    SEQUENCE#,
    BLOCK#
FROM
    V$MANAGED_STANDBY
ORDER BY
    PROCESS;

PROMPT
PROMPT Standby apply process review completed.
