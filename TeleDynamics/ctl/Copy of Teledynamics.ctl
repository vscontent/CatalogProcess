LOAD DATA
INFILE 'K:\catalog\TeleDynamics\data\Inventory.txt'				---FILE name and path which needs to load into database
APPEND
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY "\t"  trailing nullcols
(
DISTRIBUTORID CONSTANT 86,
MANUFACTURERPART,
PARTTITLE,
PARTWEIGHT,
PARTLENGTH,
PARTWIDTH,
PARTHEIGHT,
UPC,
MANUFACTURERNAME,
GROUPNAME,
CATEGORYNAME,
ACTIVE "decode(:ACTIVE,'Active','Y','N')",
PARTDESCRIPTION1 char(4000),
DISTRIBUTORSKU "(:MANUFACTURERPART)"
)   
  
     

     


  
 

 
