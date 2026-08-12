LOAD DATA
INFILE 'k:\catalog\ingramcanada\data\im_canada_final.txt'				---FILE name and path which needs to load into database
APPEND
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols
(
distributorid CONSTANT 21
,DIstributorSKU  "trim(:DIstributorSKU)"
,ManufacturerID  "trim(:ManufacturerID)"
,ManufacturerName  "trim(:ManufacturerName)"
,PartDescription1  "trim(:PartDescription1)"
,PartDescription2   "trim(:PartDescription2)"
,MSRP
,ManufacturerPart  "trim(:ManufacturerPart)"
,PartWeight
,UPC
,PartLength
,PartWidth
,PartHeight
,PartGroup  "trim(:PartGroup)"
,PartCategory  "trim(:PartCategory)"
,DISTCATEGORYCODE
,active CONSTANT 'Y'
)   
  