alter session set sort_area_size=6400000;

--create index sx_delgflag on sx_part_ca(del_flag) nologging tablespace indx;

update sx_part_ca a set GRPNM=(select GRPNM from sx_newcats b where b.CATCODE=a.SX_CATCODE);
commit;
update sx_part_ca a set CATNM=(select CATNM||'-'||SUBCATNM from sx_newcats b where b.CATCODE=a.SX_CATCODE);
commit;

--update sx_part_ca set GRPCD=substr(sx_catcode,1,3) ,CATCD=substr(sx_catcode,4,3) where del_flag is null;
--commit;

--UPDATE SX_PART_ca a set grpnm=(select cname from sx_c1 where c1=a.grpcd) where del_flag is null;
--commit;

--UPDATE SX_PART_ca a set catnm=(select cname from sx_c2 where c2=a.catcd and c1=a.grpcd) where del_flag is null;
--commit;

--drop index sx_delgflag;

quit;