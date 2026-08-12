LOAD DATA
INFILE 'k:\catalog\arrow\Data\Arrow.txt'				---FILE name and path which needs to load into database
truncate
INTO TABLE arrow_staging						---Table name to load above file
FIELDS TERMINATED BY "	"  trailing nullcols 
(
DIstributorSKU  "trim(:DIstributorSKU)"
,cost 

)  
     