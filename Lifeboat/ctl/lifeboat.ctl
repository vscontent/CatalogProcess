LOAD DATA
INFILE 'K:\catalog\Lifeboat\Data\Lifeboat.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
DISTRIBUTORID constant 88
,FILLER1
,DISTRIBUTORSKU
,MANUFACTURERNAME
,MANUFACTURERPART
,PARTTITLE
,COST
,DISTCATEGORYNAME
,MSRP
,FILLER2
,QUANTITYONHAND
,FILLER3
,GROUPNAME constant "Software Products"
,CATEGORYNAME "decode(:DISTCATEGORYNAME,'Operating Systems','Operating Systems','Software')"
,active constant 'Y'
)