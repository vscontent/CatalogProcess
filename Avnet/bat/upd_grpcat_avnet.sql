
update avnet_part a set PARTGROUPCODE=(select substr(PARTCATEGORY,1,instr(PARTCATEGORY,'>',1,2)-1)
from avnet_part where SKU=a.SKU);
commit;

update avnet_part a set PARTCATEGORYCODE=(select substr(PARTCATEGORY,instr(PARTCATEGORY,'>',1,2)+1,length(PARTCATEGORY))
from avnet_part where SKU=a.SKU);
commit;

exit;