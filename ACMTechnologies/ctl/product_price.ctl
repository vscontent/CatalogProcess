LOAD DATA
INFILE 'K:\catalog\ACMTechnologies\data\Product_Price.txt'				---FILE name and path which needs to load into database
truncate
INTO TABLE product_price							---Table name to load above file
FIELDS TERMINATED BY "\t" optionally enclosed by '"' trailing nullcols
(
 ACM "trim(:ACM)"
,ATTRIBUTE1 "trim(:ATTRIBUTE1)"
,PRODUCT_TYPE "trim(:PRODUCT_TYPE)"
,DESCRIPTION "trim(:DESCRIPTION)"
,YIELD "trim(:YIELD)"
,UOM "trim(:UOM)"
,PRICE "trim(:PRICE)"
,WEIGHT  "trim(:WEIGHT)"
 )