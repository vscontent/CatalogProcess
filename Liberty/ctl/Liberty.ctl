LOAD DATA
INFILE 'K:\catalog\Liberty\data\Liberty.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "	" optionally enclosed by '"' trailing nullcols
(
Distributorid constant 67
,MANUFACTURERPART "trim(:MANUFACTURERPART)"
,DISTRIBUTORSKU "trim(:DISTRIBUTORSKU)"
,GROUPNAME
,CATEGORYNAME 
,MANUFACTURERNAME
,PARTTITLE  char(4000)
,COST "to_number(replace(replace(:COST,',',''),'$',''))"
,QUANTITYONHAND
,IMAGEURL
,active constant 'Y'
)