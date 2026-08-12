LOAD DATA
INFILE 'K:\catalog\BlacBox\Data\blackbox.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "\t"  trailing nullcols
(
Distributorid constant 96
,DIstributorSKU
,UPC
,ManufacturerName
,PartTitle
,PartDescription1
,Cost
,Filler4
,PartDescription2
,PartURL
,ImageURL
,DistCategoryName
,Filler3
,ShipWeight
,Filler1
,Filler2
,GROUPNAME "substr(:DistCategoryName || ' >', 0, instr(:DistCategoryName,'>',1) - 2)"
,CATEGORYNAME "substr(:DistCategoryName || ' >', instr(:DistCategoryName || ' >','>',1) + 2, instr(:DistCategoryName || ' >','>',1,2) -(instr(:DistCategoryName || ' >','>',1) + 2))"
,active constant 'Y'
)