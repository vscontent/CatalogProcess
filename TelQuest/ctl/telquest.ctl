LOAD DATA
INFILE 'K:\CATALOG\telquest\DATA\telquest.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' TRAILING NULLCOLS
(
DistributorID constant 114
,ManufacturerPart  
,DIstributorSKU
,PARTTITLE
,Cost
,QuantityonHand
,MANUFACTURERNAME
,filler1 
,groupname 
,MSRP  "REPLACE(REPLACE(REPLACE(:MSRP,'- None -',0),'2 / L',0),',','')"
,ACTIVE CONSTANT 'Y'
)
