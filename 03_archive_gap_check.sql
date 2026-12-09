
-- ============================================================
-- Script : 03_archive_gap_check.sql
-- Purpose: Identify archive gaps on standby database
-- Database: Oracle 19c
-- Access  : Read-only
-- Run on  : Physical standby
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100

COLUMN THREAD# FORMAT 999
COLUMN LOW_SEQUENCE# FORMAT 99999999
COLUMN HIGH_SEQUENCE# FORMAT 99999999

SELECT
    THREAD#,
    LOW_SEQUENCE#,
    HIGH_SEQUENCE#
FROM
    V$ARCHIVE_GAP;

PROMPT
PROMPT Archive gap check completed.
PROMPT No rows returned means no currently reported archive gap.
