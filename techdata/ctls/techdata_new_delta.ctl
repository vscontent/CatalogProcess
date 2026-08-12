LOAD DATA
INFILE 'K:\catalog\techdata\data\techdata_all.txt'				
append
INTO TABLE DISTPART_STAGING
FIELDS TERMINATED BY "\t"  trailing nullcols
(
DISTRIBUTORID CONSTANT 1
,DISTRIBUTORSKU "trim(:DISTRIBUTORSKU) "
,FILLER7
,parttitle  char(4000)  "trim(:parttitle) "
,MANUFACTURERPART "trim(:MANUFACTURERPART)"
,MANUFACTURERNAME
,FILLER1
,FILLER2
,FILLER3
,FILLER4
,FILLER5
,GROUPNAME
,FILLER6
,CATEGORYNAME
,ARTICLECREATIONDATE FILLER
,CNETAVAILABLE FILLER
,CNETID FILLER
,MSRP
,FILLER8
,FILLER9
,FILLER10
,QUANTITY1
,ReturnAllowed "decode(:ReturnAllowed,'N','Y','N')"
,AuthRequired
,EndCutomerComments
,FrieghtPolicyComments
,MAT_GRP FILLER
,ProdHierDescr FILLER
,countryoforigin
,ACTIVE CONSTANT 'Y'
)










































































