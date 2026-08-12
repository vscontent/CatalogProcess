SET serveroutput ON feed ON

CREATE INDEX diststg_distid  ON distpart_staging(distributorid,distributorsku) nologging tablespace TS_INDX_NEW;
CREATE INDEX diststg_acti on distpart_staging(active) nologging tablespace TS_INDX_NEW;

update distpart_staging set active='N' where distributorid=76
and( REPLACE(upper(Parttitle),',',' ')||' ' LIKE '% NO LONGER AVAILABLE %' OR  ' '||REPLACE(upper(Parttitle),',',' ')||' ' LIKE '% EOL %' OR ' '||REPLACE(upper(Parttitle),',',' ')||' ' LIKE '% DISCONTINUED %');
commit;


EXIT;