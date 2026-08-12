update distpart_staging a set MANUFACTURERNAME=(select mfg_name  from sp_mfr  where mfg_cd=substr(a.DISTRIBUTORSKU,1,3))
where distributorid=89;
commit;
exit;