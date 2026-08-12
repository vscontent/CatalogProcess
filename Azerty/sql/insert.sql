insert into az_part_new 
select * from az_part_new2 a
where  not exists (select 1 from az_part_new where AZERTYSKU=a.AZERTYSKU);
commit;
exit;
