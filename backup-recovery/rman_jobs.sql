-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Database-wide jobs: root/non-CDB. Recent control-file history; COMPLETED does not prove recoverability, and absence does not prove no backup.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-RMAN_BACKUP_JOB_DETAILS.html
SELECT session_key, input_type, status, start_time, end_time, output_device_type, output_bytes, elapsed_seconds
FROM v$rman_backup_job_details
WHERE start_time >= SYSDATE - 7
ORDER BY start_time DESC, session_key DESC;
