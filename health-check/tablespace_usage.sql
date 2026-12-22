-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Run in intended open PDB/non-CDB or root for its scope. Max possible capacity includes growth constraints; not allocated or guaranteed reserved. Undo includes expired and unexpired segments.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/DBA_TABLESPACE_USAGE_METRICS.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/DBA_TABLESPACES.html
SELECT m.tablespace_name, t.contents, t.status,
       ROUND(m.used_space * t.block_size / 1048576, 2) AS used_mib,
       ROUND(m.tablespace_size * t.block_size / 1048576, 2) AS max_possible_mib,
       ROUND(m.used_percent, 2) AS used_pct_of_max
FROM dba_tablespace_usage_metrics m
JOIN dba_tablespaces t ON t.tablespace_name = m.tablespace_name
ORDER BY m.used_percent DESC NULLS LAST, m.tablespace_name;
