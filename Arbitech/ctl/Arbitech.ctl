LOAD DATA
INFILE 'K:\catalog\Arbitech\Data\arbitech.csv'
APPEND
INTO TABLE DISTPART_STAGING
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
DistributorID constant 97
,ManufacturerName
,ManufacturerPart
,DIstributorSKU
,PARTTITLE "trim(:PARTTITLE)"
,StreetPrice
,filler1
,filler2
,MSRP
,upc
,PartDescription1 char(4000)
,GroupName	  "trim(:GroupName)"
,CategoryName     "trim(:CategoryName)"
,EndOfLifeFlag
,PartWeight filler
,ShipWeight filler
,PartLength filler
,PartWidth filler
,PartHeight filler
,ShipVia
,Quantity1
,Quantity2
,Quantity1Date    "to_date(:Quantity1Date,'MM/DD/YYYY')"
,Active "decode(upper(:EndOfLifeFlag),'Y','N','Y')"
)

