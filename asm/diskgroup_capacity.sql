-- Oracle Database 19c; read-only diagnostic. Documentation-reviewed; not live tested.
-- Approved ASM connection. Does not discover new disk groups. Capacity is meaningful for mounted groups; FREE_MB differs from usable capacity. FLEX/EXTEND zero mirror/usable metrics are not proof of zero capacity.
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-ASM_DISKGROUP_STAT.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-ASM_DISKGROUP.html
-- Reference: https://docs.oracle.com/en/database/oracle/oracle-database/19/ostmg/part-ii-oracle-asm-instances-and-disk-groups/administering-oracle-asm-disk-groups.html
SELECT name, state, type, total_mb, free_mb, required_mirror_free_mb, usable_file_mb, offline_disks
FROM v$asm_diskgroup_stat
ORDER BY name;
