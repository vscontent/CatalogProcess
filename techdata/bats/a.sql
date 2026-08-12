insert into DISTPART_STAGING
select * from DISTPART_STAGING_old where distributorid=1;
commit;

insert into DISTPART_STAGING
select * from DISTPART_STAGING_ANN a where not exists (select 1 from DISTPART_STAGING d
where d.manufacturerpart=a.manufacturerpart and  distributorid=1);
commit;

exit;