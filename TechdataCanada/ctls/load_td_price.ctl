LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\products.txt'
truncate
INTO table td_ca_price
FIELDS TERMINATED BY "\t"
TRAILING NULLCOLS
(grp,
cat,
sub,
vend_code,
manu_Part,
part_num,
descr,
retail,
UPC
)

