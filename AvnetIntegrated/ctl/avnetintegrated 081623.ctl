LOAD DATA 
INFILE  'k:\catalog\AvnetIntegrated\Data\avnet.txt'
append
INTO TABLE distpart_staging
FIELDS TERMINATED BY '\t'  optionally enclosed by '"' trailing nullcols
(
DistributorID constant 112
,DIstributorSKU
,PARTTITLE
, X Filler
,ManufacturerName
,MSRP "nvl(:MSRP,0)"
,Cost "nvl(:Cost,0)"
,UOM "nvl(:UOM,'ea')"
,Currency "nvl(:Currency,'USD')"
,Y Filler
,WeightUOM "nvl(:WeightUOM,'lb')"
,DistCategoryCode
,DistCategoryName
,GROUPNAME "substr(:DistCategoryName,1,instr(:DistCategoryName,'>',1,2)-1)"
,CATEGORYNAME "substr(:DistCategoryName,instr(:DistCategoryName,'>',1,2)+1,length(:DistCategoryName))"
, manufacturerpart ":distributorsku"
,active constant 'Y'
)