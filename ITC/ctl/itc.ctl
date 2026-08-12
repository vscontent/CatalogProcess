LOAD DATA
INFILE 'K:\catalog\ITC\data\itc.csv' 
APPEND
INTO TABLE DISTPART_STAGING
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
 DISTRIBUTORID CONSTANT 64
,manufacturerpart CHAR(500)
,distributorsku
,PARTTITLE "RTRIM(:PARTTITLE) || ' ' || RTRIM(:filler5)"
,manufacturername
,filler5 CHAR (5000)   
,PARTDESCRIPTION1 CHAR (5000) 
,UPC
,UOM
,QUANTITY1
,MSRP
,cost
,PARTWEIGHT
,QUANTITYONHAND "TO_NUMBER(REGEXP_REPLACE(REPLACE(REPLACE(:QUANTITYONHAND, ',', ''), ' ', ''), '[^0-9\.]', ''))"
,filler1
,filler2
,groupname
,categoryname 
,active CONSTANT 'Y'
)		

