LOAD DATA
INFILE 'K:\CATALOG\ARLINGTON\DATA\Arlington.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' TRAILING NULLCOLS
(
DistributorID constant 98
,ManufacturerPart  "substr(:ManufacturerPart,4,length(:ManufacturerPart))"
,DIstributorSKU
,CategoryName
,ManufacturerName
,PARTTITLE
,PartDescription1
,UPC
,UOM
,filler1
,Cost
,MSRP
,PartWeight
,filler2
,QuantityonHand
,IMAGEURL
,active constant 'Y'
)