LOAD DATA
INFILE 'K:\catalog\SPRichards\data\sprichards_final.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY '\t'	trailing nullcols
(
Distributorid constant 89
,Filler1
,DIstributorSKU
,ManufacturerPart
,PartDescription1
,stockStatus
,Filler2
,UOM
,Filler3
,Filler4
,Filler5
,QUANTITY1
,Filler6
,Filler7
,QUANTITY2
,Filler8
,Filler9
,QUANTITY3
,PartWeight
,PartHeight
,PartLength
,PartWidth
,DistCategoryCode
,CountryOfOrigin
,Refurbish
,Cost
,ReferenceNumber1
,MSRP
,EndOfLifeFlag
,ReturnAllowed
,Filler10
,active constant 'Y'
)
