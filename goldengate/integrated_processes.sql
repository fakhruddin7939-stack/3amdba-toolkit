-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Integrated modes only; run capture in capture-hosting DB/container, apply in target DB/container. Empty results do not establish external process health or checkpoint freshness.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/DBA_CAPTURE.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/DBA_APPLY.html
-- Reference: https://docs.oracle.com/en/middleware/goldengate/core/19.1/admin/monitoring-oracle-goldengate-processing.html
SELECT capture_name, client_name, status, client_status, error_number
FROM dba_capture WHERE purpose = 'GoldenGate Capture' ORDER BY capture_name;
SELECT apply_name, status, error_number
FROM dba_apply WHERE purpose = 'GoldenGate Apply' ORDER BY apply_name;
