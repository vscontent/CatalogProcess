LOAD DATA
INFILE 'K:\catalog\Accutech\data\AccutechCatalog.txt'				---FILE name and path which needs to load into database
APPEND 
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols
(
distributorid CONSTANT 95
,DIstributorSKU
,ManufacturerPart
,ManufacturerID
,ManufacturerName
,PARTTITLE
,UOM
,MSRP
,Cost
,Quantity2
,Quantity3
,QuantityonHand
,MinOrderQuantity
,UPC
,PartWeight
,GroupName
,CategoryName
,SubCategoryName
,active CONSTANT 'Y'
)   
  
     

     


  
 

 
