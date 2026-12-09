
-- ============================================================
-- Script : 01_dataguard_configuration.sql
-- Purpose: Review Data Guard configuration
-- Database: Oracle 19c
-- Access  : Read-only
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100
SET VERIFY OFF

COLUMN NAME FORMAT A30
COLUMN VALUE FORMAT A100

SELECT
    NAME,
    VALUE
FROM
    V$PARAMETER
WHERE
    NAME IN (
        'db_unique_name',
        'log_archive_config',
        'log_archive_dest_1',
        'log_archive_dest_2',
        'log_archive_dest_state_1',
        'log_archive_dest_state_2',
        'fal_server',
        'fal_client',
        'standby_file_management',
        'dg_broker_start'
    )
ORDER BY NAME;

PROMPT
PROMPT Data Guard configuration parameter review completed.
