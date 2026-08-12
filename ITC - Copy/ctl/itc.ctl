LOAD DATA
INFILE 'K:\catalog\ITC\data\itc.csv' 
APPEND
INTO TABLE DISTPART_STAGING
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
DISTRIBUTORID CONSTANT 64
,distributorsku
,PARTTITLE
,groupname
,filler1
,filler2
,filler3
,filler4
,uom
,cost
,filler5
,QUANTITYONHAND	
,filler6
,manufacturerpart CHAR(500)
,PARTDESCRIPTION1 CHAR (5000)
,manufacturername CONSTANT "ITC"
,categoryname "(:groupname)"
,ACTIVE "CASE WHEN LOWER(:PARTTITLE) LIKE '%- none -%' or LOWER(:manufacturerpart) LIKE '%- none -%' or  LOWER(:PARTTITLE)like '%discontinued%' THEN 'N' ELSE 'Y' END"

)
