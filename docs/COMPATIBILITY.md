# Compatibility and privileges

All query columns and filter values checked against Oracle 19c official documentation. Data Guard lag fields also reviewed in 26ai. Other versions (including 11g, 12c, 18c, 21c and 23ai) are not asserted compatible. No DB/runtime checks done.

| Area | Context | Minimum object access |
|---|---|---|
| Health | intended DB; mounted/open for V$DATABASE | V$INSTANCE, V$DATABASE |
| Tablespaces | intended open container | DBA_TABLESPACE_USAGE_METRICS, DBA_TABLESPACES |
| Performance | current DB instance | V$SESSION |
| RMAN | root/non-CDB | V$RMAN_BACKUP_JOB_DETAILS |
| Data Guard | target standby applying instance | V$DATAGUARD_STATS |
| RAC | RAC DB, root/non-CDB | GV$INSTANCE, GV$SESSION |
| ASM | authorized ASM instance | V$ASM_DISKGROUP_STAT |
| GoldenGate | capture-hosting/target DB as applicable | DBA_CAPTURE, DBA_APPLY |

Actual underlying grants depend on database policy (dynamic view synonyms typically map to SYS V_$ or GV_$ views); use approved privilege management. No AWR, ASH, ADDM or SQL Monitor queries; verify entitlement for features such as RAC, Data Guard and GoldenGate separately. Script reference URLs appear in comments. GoldenGate integrated-only database views do not replace process-side monitoring. No test can establish correctness from script syntax alone.
