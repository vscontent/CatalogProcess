LOAD DATA
INFILE 'K:\catalog\DandhCanada\data\dandhcanada.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "|"  trailing nullcols
(
Distributorid constant 61
,stockStatus
,QuantityonHand
,Refurbish  "DECODE(:Refurbish,'y','Y','n')"
,RefurbishDate "to_date(decode(:RefurbishDate,'?','11/11/1111',:RefurbishDate),'MM/DD/YYYY')"
,DIstributorSKU
,ManufacturerPart
,UPC
,PartSubCategory
,ManufacturerName
,Cost
,RefurbishAmount
,Filler1
,ShipCost
,ShipVia
,PartWeight
,PartTitle
,PartDescription1 char(4000) "substr(:PartDescription1,1,4000)"
,msrp "DECODE(:msrp,'no',0,:msrp)"
,active constant 'Y'
)