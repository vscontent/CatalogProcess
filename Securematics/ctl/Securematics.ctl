LOAD DATA
INFILE 'K:\catalog\Securematics\Data\vstreet.csv'
APPEND
INTO TABLE DISTPART_STAGING
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
DistributorID constant 77
,DIstributorSKU
,ManufacturerPart
,PARTTITLE
,COST
,ManufacturerName
,Active constant "Y"
)

