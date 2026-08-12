LOAD DATA
INFILE 'K:\catalog\SPRichardscanada\data\sprcanada.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'  trailing nullcols
(
Distributorid constant 66
,DIstributorSKU
,Filler1
,Filler2
,Parttitle
,UOM  "substr(:UOM,1,2)"
,UPC
,Filler3
,Cost 
,MSRP  
,Filler4
,Filler5
,ACTIVE constant 'Y'
,ManufacturerPart "substr(:DIstributorSKU,4,length(:DIstributorSKU))"
)


