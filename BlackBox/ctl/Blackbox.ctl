LOAD DATA
INFILE 'K:\catalog\BlackBox\Data\blackbox.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "\t"  trailing nullcols
(
distributorid constant 96
,distributorsku "(:manufacturerpart)"
,manufacturername
,filler1
,manufacturerpart 
,upc
,groupname
,filler6
,msrp "nvl(:msrp,0)"
,cost "nvl(:cost,0)"
,quantityonhand "to_number(decode((:quantityonhand),'In Stock',0,:quantityonhand))"
,imageurl
,filler2
,filler3
,filler4
,filler5
,filler7
,shipweight "nvl(:shipweight,0)"
,active "decode(:active,'Discontinued','N','Y')"
)
