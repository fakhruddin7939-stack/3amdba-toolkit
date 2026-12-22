-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Current instance; snapshot only. Repeat samples; non-waiting does not prove on-CPU. Counts alone cannot establish root cause.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-SESSION.html
SELECT wait_class, event, COUNT(*) AS waiting_sessions
FROM v$session
WHERE type = 'USER' AND status = 'ACTIVE' AND state = 'WAITING' AND wait_class <> 'Idle'
GROUP BY wait_class, event
ORDER BY waiting_sessions DESC, wait_class, event;
