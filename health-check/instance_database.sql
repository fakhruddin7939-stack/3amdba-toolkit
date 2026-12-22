-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Use an approved account on the intended database; second query requires mounted/open DB. Instance state does not prove app connectivity.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-INSTANCE.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-DATABASE.html
SELECT instance_number, instance_name, version, status, database_status, logins, startup_time, archiver
FROM v$instance;
SELECT database_role, open_mode, log_mode, protection_mode, protection_level
FROM v$database;
