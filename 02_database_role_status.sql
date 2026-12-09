
-- ============================================================
-- Script : 02_database_role_status.sql
-- Purpose: Verify database role and open mode
-- Database: Oracle 19c
-- Access  : Read-only
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100

COLUMN DB_NAME FORMAT A15
COLUMN DB_UNIQUE_NAME FORMAT A25
COLUMN DATABASE_ROLE FORMAT A25
COLUMN OPEN_MODE FORMAT A25
COLUMN PROTECTION_MODE FORMAT A25
COLUMN PROTECTION_LEVEL FORMAT A25
COLUMN SWITCHOVER_STATUS FORMAT A25

SELECT
    DBID,
    NAME AS DB_NAME,
    DB_UNIQUE_NAME,
    DATABASE_ROLE,
    OPEN_MODE,
    PROTECTION_MODE,
    PROTECTION_LEVEL,
    SWITCHOVER_STATUS
FROM
    V$DATABASE;

PROMPT
PROMPT Database role and open mode verification completed.
