LOAD DATA
INFILE 'K:\CATALOG\Staples\DATA\staples.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY  '~'  TRAILING NULLCOLS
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
,filler1 CHAR(10000) "SUBSTR(:filler1,1,299)"
,ACTIVE CONSTANT 'Y'

)
