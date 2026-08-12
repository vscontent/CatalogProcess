LOAD DATA
INFILE 'k:\catalog\dandh\data\dandh2.txt'
TRUNCATE
INTO TABLE distpart_staging_dh
FIELDS TERMINATED BY '|'  TRAILING NULLCOLS 
(
Distributorid constant 16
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
,PartDescription1 char(10000) 
,msrp "TO_NUMBER(CASE WHEN LENGTH(TRIM(TRANSLATE(:msrp, ' .0123456789', ' ')))>0 THEN '0' ELSE :msrp END)"
,active constant 'Y'
,filler2
,filler3
,filler4
,WARNINGS CHAR(10000) NULLIF WARNINGS=BLANKS "SUBSTR(:WARNINGS,1,4000)"
)
