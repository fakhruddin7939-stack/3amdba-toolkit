-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- RAC-approved account, intended root/non-CDB. GV$ visible instances are not complete Clusterware health; use instance+SID identity. No session termination.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-INSTANCE.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-SESSION.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/racad/monitoring-performance.html
SELECT inst_id, instance_name, status, database_status, startup_time
FROM gv$instance ORDER BY inst_id;
SELECT inst_id, sid, serial#, blocking_instance, blocking_session, event, wait_class
FROM gv$session
WHERE type = 'USER' AND state = 'WAITING' AND blocking_session_status = 'VALID'
ORDER BY inst_id, sid;
