LOAD DATA
INFILE 'K:\catalog\Lifeboat\Data\pricelist.csv'
truncate
INTO TABLE lifeboat_price
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
INTERNAL_USE2
,LIFEBOAT_SKU
,MANUFACTURERNAME
,MANUFACTURERPART
,PART_DESCRIPTION
,COSTPRICE
,CATEGORY
,MSRP
,INTERNAL_USE
,QUANTITY
,WAREHOUSE
,PARTCATEGORY constant "Software Products"
,PARTSUBCATEGORY "decode(:CATEGORY,'Operating Systems','Operating Systems','Software')"
)