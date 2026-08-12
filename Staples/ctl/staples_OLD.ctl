LOAD DATA
INFILE 'K:\CATALOG\Staples\DATA\Staples.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' TRAILING NULLCOLS
(
DistributorID constant 116
,ManufacturerPart 
,MANUFACTURERNAME
,DIstributorSKU
,groupname 
,categoryname	
,QuantityonHand
,MSRP
,Cost
,UOM
,PARTTITLE
,partdescription1 CHAR(4000) "SUBSTR(:partdescription1,1,3999)"
,filler1
,ACTIVE CONSTANT 'Y'

)
