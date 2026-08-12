LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\manuf.txt'
INTO table td_CA_mfr
truncate 
FIELDS TERMINATED BY "	" OPTIONALLY ENCLOSED BY '~'
trailing nullcols
(VEND_CODE,VEND_NAME,TD_MFR_ID,tL_MFR_ID)
