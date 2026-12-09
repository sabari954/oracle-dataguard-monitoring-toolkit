
-- ============================================================
-- Script : 08_dataguard_health_report.sql
-- Purpose: Consolidated Data Guard health overview
-- Database: Oracle 19c
-- Access  : Read-only
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100

COLUMN DB_UNIQUE_NAME FORMAT A25
COLUMN DATABASE_ROLE FORMAT A25
COLUMN OPEN_MODE FORMAT A25
COLUMN PROTECTION_MODE FORMAT A25
COLUMN NAME FORMAT A25
COLUMN VALUE FORMAT A35
COLUMN UNIT FORMAT A20

PROMPT
PROMPT ==========================================
PROMPT 1. DATABASE ROLE AND STATUS
PROMPT ==========================================

SELECT
    DB_UNIQUE_NAME,
    DATABASE_ROLE,
    OPEN_MODE,
    PROTECTION_MODE,
    SWITCHOVER_STATUS
FROM
    V$DATABASE;

PROMPT
PROMPT ==========================================
PROMPT 2. DATA GUARD LAG
PROMPT ==========================================

SELECT
    NAME,
    VALUE,
    UNIT
FROM
    V$DATAGUARD_STATS
WHERE
    NAME IN ('transport lag', 'apply lag');

PROMPT
PROMPT ==========================================
PROMPT 3. ARCHIVE DESTINATION ERRORS
PROMPT ==========================================

SELECT
    DEST_ID,
    STATUS,
    ERROR
FROM
    V$ARCHIVE_DEST
WHERE
    ERROR IS NOT NULL;

PROMPT
PROMPT ==========================================
PROMPT 4. CURRENT ARCHIVE GAP
PROMPT ==========================================

SELECT
    THREAD#,
    LOW_SEQUENCE#,
    HIGH_SEQUENCE#
FROM
    V$ARCHIVE_GAP;

PROMPT
PROMPT ==========================================
PROMPT DATA GUARD HEALTH REPORT COMPLETED
PROMPT ==========================================
