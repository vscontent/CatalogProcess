LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\products.txt'
truncate
INTO table td_ca_price
FIELDS TERMINATED BY "	" OPTIONALLY ENCLOSED BY '~'
TRAILING NULLCOLS
( grp ,cat,sub nullif sub=BLANKS,vend_code,manu_Part,part_num,descr,cost,retail,qty,list_price,Eff_date DATE "MM/DD/YY",tech_fax,status)
