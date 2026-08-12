update distpart_staging a set groupname=(select GRPNM from sx_newcats b where b.CATCODE=a.distcategorycode)
where distributorid=51 and exists (select GRPNM from sx_newcats b where b.CATCODE=a.distcategorycode);

COMMIT;

update distpart_staging a set categoryname=(select CATNM||'-'||SUBCATNM from sx_newcats b where b.CATCODE=a.distcategorycode)
where distributorid=51 and exists (select CATNM||'-'||SUBCATNM from sx_newcats b where b.CATCODE=a.distcategorycode);

COMMIT;

/

quit;