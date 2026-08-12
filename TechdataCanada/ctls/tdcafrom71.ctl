LOAD DATA
INFILE 'K:\catalog\TechdataCanada\Data2\techdataCA.txt'				---FILE name and path which needs to load into database
APPEND
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
 trailing nullcols
(
distributorid CONSTANT 11
,FILLER1
,ManufacturerName
,ManufacturerPart
,DIstributorSKU
,PARTTITLE
,cost
,FILLER2
,MSRP
,QUANTITYONHAND
,UPC
,active CONSTANT 'Y'
)   
  