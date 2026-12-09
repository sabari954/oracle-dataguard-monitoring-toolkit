# Oracle Data Guard Monitoring and Diagnostic Toolkit

A collection of read-only SQL scripts for monitoring and reviewing Oracle Data Guard configurations.

## Overview

This toolkit provides DBAs with SQL-based checks to review Data Guard configuration, database roles, redo transport, archive gaps, apply lag, archive destinations and standby recovery processes.

**Target database:** Oracle Database 19c

## Repository Structure

```text
oracle-dataguard-monitoring-toolkit/
│
├── 01_dataguard_configuration.sql
├── 02_database_role_status.sql
├── 03_archive_gap_check.sql
├── 04_redo_transport_status.sql
├── 05_apply_lag_monitoring.sql
├── 06_archive_destination_status.sql
├── 07_standby_apply_processes.sql
├── 08_dataguard_health_report.sql
│
├── README.md
└── LICENSE
```

## Scripts and Features

| Script | Description |
|---|---|
| 01 | Reviews Data Guard initialization parameters |
| 02 | Checks database role and open mode |
| 03 | Identifies currently reported archive gaps |
| 04 | Reviews redo transport destination status |
| 05 | Monitors transport lag and apply lag |
| 06 | Reviews archive destination configuration |
| 07 | Reviews standby apply and recovery processes |
| 08 | Provides a consolidated Data Guard health overview |

## Prerequisites

- Oracle Database 19c.
- Access to the primary and/or physical standby database as appropriate.
- Read access to the required Oracle dynamic performance views.
- SQL*Plus or Oracle SQL Developer.

## Execution

1. Connect to the appropriate database.
2. Review the comments at the beginning of the selected script.
3. Execute the script using SQL*Plus or SQL Developer.
4. Review the output and investigate any reported errors or gaps.

Run standby-specific scripts on the physical standby database.

## Important Notes

- These scripts are intended for read-only monitoring and diagnostics.
- They do not perform switchover, failover, recovery, or configuration changes.
- Results depend on the actual Data Guard configuration and available privileges.
- An empty archive gap result does not independently establish complete Data Guard health.
- Validate all scripts in a non-production environment before operational use.

## Author

**Sabari Alagirisamy**

Oracle Database Administration | Oracle Cloud Infrastructure | PeopleSoft Administration

## License

This project is licensed under the MIT License.
