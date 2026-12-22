-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Target standby applying instance. Repeat on same instance across metric refresh. Unchanged DATUM_TIME means source metrics have not refreshed; zero lag alone is insufficient. Primary returns no rows.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-DATAGUARD_STATS.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/26/refrn/V-DATAGUARD_STATS.html
SELECT name, value, unit, time_computed, datum_time
FROM v$dataguard_stats
WHERE name IN ('apply lag', 'transport lag')
ORDER BY name;
