set serverout on feed on

delete from distpart_staging d where not exists
(select 1 from arrow_staging where distributorsku=d.distributorsku ) and distributorid=91;

COMMIT;
/

quit;