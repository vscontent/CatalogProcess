LOAD DATA
INFILE 'k:\catalog\Bluestar\Data\blstr.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "\t"  
trailing nullcols
(
Distributorid constant 90
,ManufacturerName
,Filler1
,ManufacturerPart
,Cost
,MSRP
,Filler3
,SERIAL_FLAG
,filler4
,PartWeight
,CountryOfOrigin
,Parttitle
,DistCategoryName
,QuantityonHand filler
,filler5
,QUANTITY2
,x1 filler
,x2 filler
,x3 filler
,x4 filler
,x5 filler
,x6 filler
,x7 filler
,x8 filler
,x9 filler
,x10 filler
,x11 filler
,distributorsku ":ManufacturerPart"
,active "CASE WHEN ' '||REPLACE(upper(:Parttitle),',',' ')||' ' LIKE '% NO LONGER AVAILABLE %' OR  ' '||REPLACE(upper(:Parttitle),',',' ')||' ' LIKE '% EOL %' OR ' '||REPLACE(upper(:Parttitle),',',' ')||' ' LIKE '% DISCONTINUED %'THEN 'N' ELSE 'Y' END"
)
