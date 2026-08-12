LOAD DATA 
INFILE 'K:\catalog\TechdataCanada\Data2\techdataCA.txt'
--replace
truncate

INTO TABLE td_ca_pricefile
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
trailing nullcols
(
PDATE
,MFRNAME
,MFRPART
,TDSKU
,PDESC
,UNKNWM1
,UNKNWM2
,retail
,UNKNWM4
,UPC)