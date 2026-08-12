LOAD DATA
INFILE 'k:\catalog\ingram\data\ingram_final.txt'				---FILE name and path which needs to load into database
APPEND
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols
(
distributorid CONSTANT 2
,DIstributorSKU  "trim(:DIstributorSKU)"
,ManufacturerID  "trim(:ManufacturerID)"
,ManufacturerName "trim(:ManufacturerName)"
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
,DISTCATEGORYCODE "SUBSTR(:DISTCATEGORYCODE,1,4)"
,filler1
,filler2
,filler3
,compliance_info
,active CONSTANT 'Y'
)   
  