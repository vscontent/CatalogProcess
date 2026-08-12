LOAD DATA
INFILE 'K:\catalog\azerty\data\azrty.txt'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY "\t"  trailing nullcols
(
Distributorid constant 60
,DIstributorSKU
,ManufacturerName
,ManufacturerID
,ManufacturerPart
,filler5
,Parttitle
,MinOrderQuantity
,UOM
,EnteredOn  "to_date(:EnteredOn,'MM/DD/YYYY')"
,LastUpdatedOn "to_date(:LastUpdatedOn,'MM/DD/YYYY')"
,filler1
,QUANTITY1
,filler2
,QUANTITY2
,QUANTITY3
,QUANTITY4
,QUANTITY5
,QUANTITY6
,QUANTITY7
,QUANTITY8
,QUANTITY9
,QUANTITY10
,QUANTITY11
,QUANTITY12
,QUANTITY13
,QUANTITY14
,QUANTITY15
,QUANTITY16
,QUANTITY17
,QUANTITY18
,QUANTITY19
,QUANTITY20
,QuantityonHand
,PartWeight
,filler3
,MSRP
,DistCategoryCode
,DISTCATEGORYNAME
,GroupName
,CategoryName
,CountryOfOrigin
,ReferenceNumber1
,Filler4
,active constant 'Y'
,PartDescription1 ":Parttitle"
)
