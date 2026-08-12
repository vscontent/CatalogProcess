LOAD DATA
INFILE 'k:\catalog\immix\Data\VARST_IMX_MASTER.TXT'				---FILE name and path which needs to load into database
APPEND
INTO TABLE distpart_staging						---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols 
(
DistributorID constant 111
,DIstributorSKU  "trim(:DIstributorSKU)"
,cost
,QuantityonHand
,ETA
,parttitle
,ManufacturerName
,ManufacturerPart "trim(:ManufacturerPart)"
,Filler1
,Filler2
,EndCutomerComments
,UPC
,UOM
,CATEGORYNAME
,active constant 'Y'
)  
     
  
     

     


  
 

 
