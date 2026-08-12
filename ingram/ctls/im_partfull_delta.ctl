LOAD DATA 
INFILE 'k:\catalog\ingram\data\ingram_final.txt'
--replace
truncate

INTO TABLE im_partfull_delta
FIELDS TERMINATED BY "	" 
-- OPTIONALLY ENCLOSED BY '"'
trailing nullcols
(
PART_NO "trim(:PART_NO)",
VENDORCODE "trim(:VENDORCODE)",
VENDOR "trim(:VENDOR)",
DESCRIPT1 "trim(:DESCRIPT1)",
DESCRIPT2,
RETAIL,
VEND_PART "trim(:VEND_PART)",
WEIGHT,
UPC,
LENGTH,
WIDTH,
HEIGHT,
GRPNM,
CATNM,
CATSUBCAT)