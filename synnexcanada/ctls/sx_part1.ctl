LOAD DATA 
INFILE 'K:\catalog\synnexcanada\data\sx_canada.txt' 
truncate
INTO TABLE SX_part_ca 
FIELDS TERMINATED BY '~'
TRAILING NULLCOLS
(
MANUFACTURERPART,
SX_INTPARTNO,
SYNNEXSKU,
STATUS_CODE,
PARTDESCRIPTION,
MANUFACTURERNAME,
SX_CATCODE,
shipweight,
UPC,
UNSPSC_CODE,
partlength,
partwidth,
partheight,
gov_class
)
