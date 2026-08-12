LOAD DATA 
INFILE 'k:\catalog\techdatacanada\docs\discontinuedparts.txt'
truncate
INTO table TD_ca_DISC_PARTS
FIELDS TERMINATED BY "	"
TRAILING NULLCOLS
( 
DISC_DATE date "mm/dd/yyyy",
SC,
TDSKU,
COMM_CODE,
MFRPART,
MFRNAME,
MFRALIAS,
DESCRIPTION,
ALTERNT_PART
)
