LOAD DATA 
INFILE  'k:\catalog\Avnet\Data\avnet.txt'
append
INTO TABLE distpart_staging
FIELDS TERMINATED BY '\t'
TRAILING NULLCOLS 
(
DistributorID constant 50
,DIstributorSKU
,PARTTITLE
, X Filler
,ManufacturerName
,MSRP
,Cost
,UOM
,stockStatus
,Currency
,QuantityonHand
,ShipWeight
,WeightUOM
,Filler1
,DistCategoryCode
,DistCategoryName
,GROUPNAME "substr(:DistCategoryName,1,instr(:DistCategoryName,'>',1,2)-1)"
,CATEGORYNAME "substr(:DistCategoryName,instr(:DistCategoryName,'>',1,2)+1,length(:DistCategoryName))"
, manufacturerpart ":distributorsku"
,active constant 'Y'
)