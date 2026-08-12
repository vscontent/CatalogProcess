-- update bluestar_part set
-- PARTGROUP=trim('.' from (substr(PRODUCTCATEGORY,1,instr(PRODUCTCATEGORY,'.')))),
-- PARTCATEGORY=trim('.' from replace(trim('.' from (substr(PRODUCTCATEGORY,instr(PRODUCTCATEGORY,'.',3,1)))),trim('.' from (substr(PRODUCTCATEGORY,instr(PRODUCTCATEGORY,'.',1,2)))),'')),
-- PARTSUBCATEGORY=trim('.' from replace(trim('.' from (substr(PRODUCTCATEGORY,instr(PRODUCTCATEGORY,'.',-3,1)))),trim('.' from (substr(PRODUCTCATEGORY,instr(PRODUCTCATEGORY,'.',2,1)))),'')),
-- partsubcategory2=trim('.' from (substr(PRODUCTCATEGORY,instr(PRODUCTCATEGORY,'.',1,3))));
-- commit;
-- rem update bluestar_part set subcat=trim('.' from (replace(partcategory||'.'||partsubcategory||'.'||partsubcategory2,'..','')));
-- rem commit;


-- UPDATE bluestar_part SET PARTCATEGORY= substr(PRODUCTCATEGORY||'.',instr(PRODUCTCATEGORY||'.','.',1,1)+1,instr(PRODUCTCATEGORY||'.','.',1,2)-(instr(PRODUCTCATEGORY||'.','.',1,1)+1))
-- ,PARTSUBCATEGORY=substr(PRODUCTCATEGORY||'.',instr(PRODUCTCATEGORY||'.','.',1,2)+1,instr(PRODUCTCATEGORY||'.','.',1,3)-(instr(PRODUCTCATEGORY||'.','.',1,2)+1))
-- ||'.'||substr(PRODUCTCATEGORY||'.',instr(PRODUCTCATEGORY||'.','.',1,3)+1,instr(PRODUCTCATEGORY||'.','.',1,4)-(instr(PRODUCTCATEGORY||'.','.',1,3)+1))
-- ||'.'||substr(PRODUCTCATEGORY||'.',instr(PRODUCTCATEGORY||'.','.',1,4)+1,instr(PRODUCTCATEGORY||'.','.',1,5)-(instr(PRODUCTCATEGORY||'.','.',1,4)+1));*/
-- 

UPDATE distpart_staging SET GROUPNAME= substr(DistCategoryName||'.',instr(DistCategoryName||'.','.',1,1)+1,instr(DistCategoryName||'.','.',1,2)-(instr(DistCategoryName||'.','.',1,1)+1))
,CATEGORYNAME=substr(DistCategoryName||'.',instr(DistCategoryName||'.','.',1,2)+1,instr(DistCategoryName||'.','.',1,3)-(instr(DistCategoryName||'.','.',1,2)+1))
||'.'||substr(DistCategoryName||'.',instr(DistCategoryName||'.','.',1,3)+1,instr(DistCategoryName||'.','.',1,4)-(instr(DistCategoryName||'.','.',1,3)+1))
||'.'||substr(DistCategoryName||'.',instr(DistCategoryName||'.','.',1,4)+1,instr(DistCategoryName||'.','.',1,5)-(instr(DistCategoryName||'.','.',1,4)+1))
where distributorid=90;

commit;

-- UPDATE distpart_staging SET active='N'  WHERE distributorid=90 AND
-- PARTTITLE LIKE '%NO LONGER AVAILABLE%';  
   
--COMMIT;

--execute update_bl_masters;
--commit;
exit;