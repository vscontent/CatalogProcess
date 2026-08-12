update ingram_new_categorization set name=trim(name),gpcode=trim(gpcode),ctcode=trim(ctcode),subcat=trim(subcat);


insert into category_staging (DISTID,GROUPID,GROUPNAME,CATEGORYID,CATEGORYNAME,FILLER1,filler2)
select 2,c.gpcode ,a.name groupname, c.ctcode,b.name categoryname,c.subcat,c.name subcategoryname from
(select * from ingram_new_categorization  where trim(ctcode)='*' and trim(subcat)='*') a
,(select * from ingram_new_categorization  where trim(ctcode)!='*' and trim(subcat)='*') b
,(select * from ingram_new_categorization  where trim(ctcode)!='*' and trim(subcat)!='*') c
where c.gpcode=a.gpcode
and c.gpcode=b.gpcode and c.ctcode=b.ctcode
and not exists (select 1 from category_staging where GROUPID=a.gpcode and CATEGORYID=b.ctcode and filler1=c.SUBCAT and distid=2)
order by 3,5,7;

commit;

quit;