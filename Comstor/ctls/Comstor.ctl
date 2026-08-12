LOAD DATA
INFILE 'K:\catalog\Comstor\data\comstor.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
Distributorid constant 92
,ManufacturerName
,ManufacturerPart
,PartTitle
,cost
,msrp
,QUANTITYONHAND
,DIstributorSKU "(:ManufacturerPart)"
,active constant 'Y'
)