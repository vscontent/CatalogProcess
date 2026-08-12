set serverout on feed on

create index dsp_staging_temp on distpart_staging(distributorid, distributorsku);
create index arrow_staging_ix on arrow_staging(distributorsku);


delete from distpart_staging d where not exists
(select 1 from arrow_staging where distributorsku=d.distributorsku ) and distributorid=91;
COMMIT;

drop index dsp_staging_temp;
drop index arrow_staging_ix;

/

quit;