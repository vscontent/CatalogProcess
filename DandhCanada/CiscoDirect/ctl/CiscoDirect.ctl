LOAD DATA
INFILE 'K:\catalog\CiscoDirect\data\CiscoDirect.txt'				
APPEND
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY '|'  trailing nullcols
(
DISTRIBUTORID CONSTANT 53
,filler7
,manufacturerpart
,parttitle
,filler1
,msrp
,UNSPSC_CODE
,filler2
,PARTWEIGHT
,GROUPNAME
,SERIAL_FLAG "DECODE(:SERIAL_FLAG,1,'Y','N')"
,CATEGORYNAME
,SUBCATEGORYNAME
,upc
,filler3
,PARTLENGTH
,PARTWIDTH
,PARTHEIGHT
,filler4
,QUANTITY1
,QUANTITY2
,filler5
,filler6
,distributorsku ":manufacturerpart"
,manufacturername CONSTANT 'Cisco'
,active CONSTANT 'Y'
)   