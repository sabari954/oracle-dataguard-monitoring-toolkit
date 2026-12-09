
-- ============================================================
-- Script : 06_archive_destination_status.sql
-- Purpose: Review archive destination configuration
-- Database: Oracle 19c
-- Access  : Read-only
-- ============================================================

SET LINESIZE 240
SET PAGESIZE 100

COLUMN DESTINATION FORMAT A50
COLUMN STATUS FORMAT A15
COLUMN TARGET FORMAT A12
COLUMN BINDING FORMAT A15
COLUMN ERROR FORMAT A60

SELECT
    DEST_ID,
    DESTINATION,
    STATUS,
    TARGET,
    BINDING,
    ERROR
FROM
    V$ARCHIVE_DEST
WHERE
    DEST_ID > 0
ORDER BY
    DEST_ID;

PROMPT
PROMPT Archive destination review completed.
