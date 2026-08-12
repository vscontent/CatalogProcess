LOAD DATA
INFILE 'K:\catalog\BlackBox\Data\blackbox.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "\t"  trailing nullcols
(
Distributorid constant 96
,DIstributorSKU
,filler4
,ManufacturerName
,PartTitle
,PartDescription1
,Cost
,QUANTITYONHAND "to_number(decode(UPPER(:QUANTITYONHAND),'IN STOCK',0,:QUANTITYONHAND))"
,PartDescription2
,PartURL char(1000)
,ImageURL
,DistCategoryName
,Filler3
,ShipWeight
,Filler1
,Filler2
,GROUPNAME "substr(:DistCategoryName || ' >', 0, instr(:DistCategoryName,'>',1) - 2)"
,CATEGORYNAME "substr(:DistCategoryName || ' >', instr(:DistCategoryName || ' >','>',1) + 2, instr(:DistCategoryName || ' >','>',1,2) -(instr(:DistCategoryName || ' >','>',1) + 2))"
,manufacturerpart ":DIstributorSKU"
,active constant 'Y'
)