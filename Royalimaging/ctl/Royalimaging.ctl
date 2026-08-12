LOAD DATA
INFILE 'K:\catalog\Royalimaging\data\Royalimaging.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY '	' 
OPTIONALLY ENCLOSED BY '"' trailing nullcols
(
Distributorid constant 65
,MANUFACTURERPART  "trim(:MANUFACTURERPART)"
,DISTRIBUTORSKU  "trim(:DISTRIBUTORSKU)"
,GROUPNAME
,CATEGORYNAME 
,MANUFACTURERNAME
,PARTTITLE  char(4000)
,FILLER1 
,FILLER2 
,PARTDESCRIPTION3  char(4000)
,QUANTITYONHAND  "to_number(decode(replace(translate(:QUANTITYONHAND,'0123456789.','***********'),'*',''),'',:QUANTITYONHAND,'0'))"
,cost
,active constant 'Y'
)