LOAD DATA 
INFILE 'K:\catalog\ingram\Categories\NEWCATS.TXT'
truncate
INTO TABLE ingram_new_categorization
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
trailing nullcols
(
name
,gpcode
,ctcode
,subcat)