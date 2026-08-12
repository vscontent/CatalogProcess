alter session set sort_area_size=64000000;

create index sx_delflag on sx_part (del_flag) nologging tablespace TS_INDX_NEW;

update sx_part a set GRPNM=(select GRPNM from sx_newcats b where b.CATCODE=a.SX_CATCODE);
commit;
update sx_part a set CATNM=(select CATNM||'-'||SUBCATNM from sx_newcats b where b.CATCODE=a.SX_CATCODE);
commit;

-- update sx_part set GRPCD=substr(sx_catcode,1,3) ,CATCD=substr(sx_catcode,4,3) where del_flag is null;
-- commit;
-- UPDATE SX_PART a set grpnm=(select cname from sx_c1 where c1=a.grpcd) where del_flag is null;
-- commit;
-- UPDATE SX_PART a set catnm=(select cname from sx_c2 where c2=a.catcd and c1=a.grpcd) where del_flag is null;
-- commit;
drop index sx_part_i1;
create index sx_part_i1			on sx_part (synnexsku) nologging tablespace TS_INDX_NEW;

quit;