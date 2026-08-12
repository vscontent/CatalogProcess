LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\comsub.txt'
INTO table td_ca_subcat
truncate
FIELDS TERMINATED BY "	"
(GRP,CAT,SUB,DESCR)
