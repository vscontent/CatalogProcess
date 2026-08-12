set serverout on feed on

create index idx_dps_distid_catcode on distpart_staging (distributorid, distcategorycode);


delete from distpart_staging where length(distcategorycode)<12 and distributorid=15;
commit;

update distpart_staging a set groupname=(select GRPNM from sx_newcats b where b.CATCODE=a.distcategorycode)
where distributorid=15 and exists (select GRPNM from sx_newcats b where b.CATCODE=a.distcategorycode);

COMMIT;

update distpart_staging a set categoryname=(select CATNM||'-'||SUBCATNM from sx_newcats b where b.CATCODE=a.distcategorycode)
where distributorid=15 and exists (select CATNM||'-'||SUBCATNM from sx_newcats b where b.CATCODE=a.distcategorycode);

COMMIT;

drop index idx_dps_distid_catcode;


/

quit;