
-- ============================================================
-- Script : 04_redo_transport_status.sql
-- Purpose: Review redo transport destination status
-- Database: Oracle 19c
-- Access  : Read-only
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100

COLUMN DEST_NAME FORMAT A25
COLUMN STATUS FORMAT A15
COLUMN TYPE FORMAT A12
COLUMN DATABASE_MODE FORMAT A20
COLUMN RECOVERY_MODE FORMAT A25
COLUMN ERROR FORMAT A60

SELECT
    DEST_ID,
    DEST_NAME,
    STATUS,
    TYPE,
    DATABASE_MODE,
    RECOVERY_MODE,
    ERROR
FROM
    V$ARCHIVE_DEST_STATUS
WHERE
    DEST_ID > 0
ORDER BY
    DEST_ID;

PROMPT
PROMPT Redo transport status review completed.
