insert into distpart_staging (DISTRIBUTORID,MANUFACTURERNAME,GROUPNAME,CATEGORYNAME,DISTRIBUTORSKU,MANUFACTURERPART,PARTTITLE,
COST,UOM,PARTWEIGHT,ACTIVE)
select distinct 73,p.brand,'ACMTECH',p2.product_type,p2.acm,p2.acm,p2.description,p2.price,p2.uom,p2.weight,'Y'
from product_model p,product_price p2
where  p.acm=p2.acm;

commit;

update distpart_staging ds set partdescription1=
parttitle||' '||(select listagg(modelno,' ') within group (order by modelno) from product_model p1 where p1.acm=ds.distributorsku
and distributorid=73  group by p1.acm)
where distributorid=73;

update distpart_staging  ds set parttitle=parttitle||' '||(select listagg(oem,' ') within group (order by oem)
from product_oem p1 where p1.acm=ds.distributorsku and ds.distributorid=73
group by p1.acm)
where distributorid=73;




commit;
exit;