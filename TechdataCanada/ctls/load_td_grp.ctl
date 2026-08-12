LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\comgrp.txt'
INTO table td_ca_grp
truncate
FIELDS TERMINATED BY "	"
trailing nullcols
(GRP,DESCR)
