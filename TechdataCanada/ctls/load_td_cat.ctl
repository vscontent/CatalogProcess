LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\comcat.txt'
INTO table td_ca_cat
truncate
FIELDS TERMINATED BY "	"
trailing nullcols
(GRP,CAT,DESCR)
