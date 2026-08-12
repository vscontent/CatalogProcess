LOAD DATA
INFILE 'K:\catalog\Accutech\data\AccutechCatalog.txt'				---FILE name and path which needs to load into database
truncate
INTO TABLE accutech_staging							---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols
(
SKU,
MFGPART,
MANUFACTURER_CODE,
MANUFACTURER_NAME,
DESCRIPTION,
BASE_UNIT_OF_MEASURE,
MSRP,
PRICE,
CA,
PA,
QTY,
MINIMUM_ORDER_QUANTITY,
UPC_CODE,
NET_WEIGHT,
ITEM_GROUP_CODE,
SUB_GROUP_1,
SUB_GROUP_2
)   
  
     

     


  
 

 
