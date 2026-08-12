LOAD DATA
INFILE 'K:\catalog\AbDistributing\data\AbDistributing.csv' 
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
 DISTRIBUTORID CONSTANT 119
,distributorsku
,manufacturerpart CHAR(500)
,DISTCATEGORYCODE
,groupname
,filler1
,categoryname "(:categoryname||'-'||:subcategoryname)"
,filler2
,subcategoryname
,PARTTITLE
,filler3
,manufacturername
,PARTDESCRIPTION1 CHAR (5000) 
,MSRP
,cost
,QUANTITYONHAND
,PARTWEIGHT	
,PARTHEIGHT	
,PARTWIDTH	
,PARTLENGTH	
,SHIPWEIGHT	
,SHIPHEIGHT	
,SHIPWIDTH	
,SHIPLENGTH	
,UPC	
,UNSPSC_CODE
,IMAGEURL
,active CONSTANT 'Y'
)		

