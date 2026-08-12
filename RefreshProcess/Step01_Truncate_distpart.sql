SET serveroutput ON feed ON;
drop index diststg_acti;
drop index diststg_distid;
drop table distpart_staging_old;

-- TRUNCATE TABLE DISTPART_STAGING;
Rename distpart_staging to distpart_staging_old;
create table distpart_staging as select * from distpart_staging_old where 1=2;


EXECUTE vs_eu_drop_indexs('DISTPART_STAGING');

EXIT;