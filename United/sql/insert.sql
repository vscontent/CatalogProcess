insert into us_part_new 
select * from us_part_new2 a
where  not exists (select 1 from us_part_new where UNITEDSKU=a.UNITEDSKU);
commit;
exit;
