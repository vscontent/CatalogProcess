LOAD DATA 
INFILE 'k:\catalog\ingramcanada\data\allvars.txt'
--replace
truncate

INTO TABLE im_partfull_ca
FIELDS TERMINATED BY "	" 
-- OPTIONALLY ENCLOSED BY '"'
trailing nullcols

(
DID       ,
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
