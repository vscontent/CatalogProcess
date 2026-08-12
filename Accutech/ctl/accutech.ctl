LOAD DATA
INFILE 'K:\catalog\Accutech\data\ATPBE388.txt'				---FILE name and path which needs to load into database
truncate
INTO TABLE accutech_part							---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols
(
MANUFACTURER,
MFGITEMNO,
ACCUTECHITEMNO,
DESCRIPTION,
MSRP,
price,
UOM,
MINORDERQTY,
ITEMGROUP,
SUBGROUP1,
SUBGROUP2
)   
  
     

     


  
 

 
