LOAD DATA
INFILE 'K:\CATALOG\waxie\DATA\waxie.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' TRAILING NULLCOLS
(
DistributorID constant 115
,ManufacturerPart  
,MANUFACTURERNAME
,DIstributorSKU
,filler1
,groupname
,filler2 
,categoryname
,Cost
,UOM
,PARTTITLE 
,QuantityonHand
,ACTIVE CONSTANT 'Y'
)


