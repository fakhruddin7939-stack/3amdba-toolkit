# Data Guard: validate freshness

Run [check_lag.sql](check_lag.sql) twice on the same standby applying instance. Compare apply and transport lag, then the timestamps. An unchanged DATUM_TIME across updates means the metric's source data has not advanced. Missing values are unknown.

Synthetic example: two samples display zero apply lag. TIME_COMPUTED moves from 10:00 to 10:02, while DATUM_TIME remains 09:58. Do not conclude that the target is synchronized. Check metric freshness before inferring the cause. No restarts or role changes are warranted by these observations alone.

[19c reference](https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-DATAGUARD_STATS.html) · [26ai reference](https://docs.oracle.com/en/database/oracle/oracle-database/26/refrn/V-DATAGUARD_STATS.html). Both references reviewed; runtime compatibility not tested.
