LOAD DATA 
INFILE 'K:\catalog\synnex\category_list.txt' 
TRUNCATE
INTO TABLE sx_newcats1 
FIELDS TERMINATED BY ','
optionally enclosed by '"' 
TRAILING NULLCOLS
(
CATCODE,
GRPNM,
CATNM,
SUBCATNM,
UNSPSC
)
