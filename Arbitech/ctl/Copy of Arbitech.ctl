LOAD DATA
INFILE 'K:\catalog\Arbitech\Data\Arbitech.csv'
truncate
INTO TABLE ARBITECH_PART
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
mfg
,mfg_pn
,arbitech_pn
,part_desc	"trim(:part_desc)"
,list
,liquidation
,map
,msrp
,upc
,marketing_desc	char(400) "trim(:marketing_desc)"
,master_cat	"trim(:master_cat)"
,sub_cat	"trim(:sub_cat)"
,eol
,part_weight
,ship_weight
,part_length
,part_width
,part_height
,ship_via
,inv_ats
,inv_ib
)


