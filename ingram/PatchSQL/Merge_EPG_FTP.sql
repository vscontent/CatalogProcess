-- Merge EPG Catalog with FTP

-- run im_partfull2_EPG.bat 

-- select count(1) from im_partfull_old a where
-- not exists (select 1 from im_partfull b
-- where b.part_no = a.part_no);

insert into im_partfull (
DID            ,
PART_NO        ,
VEND_PART      ,
VENDOR         ,
CATSUBCAT      ,
DESCRIPT1      ,
DESCRIPT2      ,
RETAIL         ,
WEIGHT         ,
UPC          
)
select
2, 
PART_NO        ,
VEND_PART      ,
VENDOR         ,
CATSUBCAT      ,
DESCRIPT1      ,
DESCRIPT2      ,
RETAIL         ,
WEIGHT         ,
UPC            
from im_partfull_EPG a
where
 not exists (select 1 from im_partfull b
where b.part_no = a.part_no);

commit;
          
