LOAD DATA 
INFILE 'K:\catalog\ingramcanada\ALL\all_21.txt'
--replace
truncate

INTO TABLE TEMP_SANDESH_IM
FIELDS TERMINATED BY "	" 
-- OPTIONALLY ENCLOSED BY '"'
trailing nullcols

(
DID ,
PART_NO   ,
VEND_PART ,
VENDORCODE,
VENDOR    ,
CATSUBCAT ,
GRPCD     ,
GRPNM     ,
CATCD     ,
CATNM     ,
DESCR     ,
DESCRIPT1 ,
DESCRIPT2 ,
RETAIL    ,
WEIGHT    ,
LENGTH    ,
WIDTH     ,
HEIGHT    ,
UPC       
)
