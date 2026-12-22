# 3AM DBA Toolkit

Original open-source Oracle DBA diagnostic SQL, with a read-only, documented first release candidate. No automated DB connection, remediation, credentials, telemetry or AI calls.

## Diagnostic modules

| Area | Utility |
|---|---|
| Health | [Instance and database](health-check/instance_database.sql), [Tablespace capacity](health-check/tablespace_usage.sql) |
| Performance | [Current waits](performance/current_waits.sql) |
| RMAN | [Recent backup jobs](backup-recovery/rman_jobs.sql) |
| Data Guard | [Lag and freshness](data-guard/check_lag.sql), [interpretation example](data-guard/check-lag.md) |
| RAC | [Instances and waiting sessions](rac/instance_waiters.sql) |
| ASM | [Disk group capacity](asm/diskgroup_capacity.sql) |
| GoldenGate | [Integrated database processes](goldengate/integrated_processes.sql) |

## Usage
1. Review the query comments and [compatibility matrix](docs/COMPATIBILITY.md).
2. Confirm database/container/instance identity and licensing. Use an approved account with only required object SELECT permissions; never grant privileges automatically. SQL*Plus or SQLcl can run a reviewed file with @path/to/file.sql; select individual query blocks where contexts differ.
3. Protect output; even diagnostic queries can expose metadata or consume resources. Use repeated samples when indicated. Verify remediation independently; no script performs it.

## Validate offline
```bash
python3 -m unittest discover -s tests -v
```

No live Oracle runtime has been tested. Oracle 19c documentation was reviewed; 26ai documentation was reviewed for Data Guard lag only. See [architecture](ARCHITECTURE.md), [contribution guidance](CONTRIBUTING.md), [security](SECURITY.md), and [release gates](docs/RELEASE_AND_ADOPTION.md).

Apache License 2.0; see [LICENSE](LICENSE). Independent community project; no Oracle or OpenAI affiliation or endorsement.
