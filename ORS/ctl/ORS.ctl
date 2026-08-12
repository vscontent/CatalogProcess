LOAD DATA
INFILE 'K:\Catalog\ORS\data\ors.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' TRAILING NULLCOLS
(
DISTRIBUTORID CONSTANT  118
,DISTRIBUTORSKU
,UNSPSC_CODE
,UPC
,MANUFACTURERPART
,UOM
,CATEGORYNAME
,GROUPNAME 
,MANUFACTURERNAME
,X FILLER
,PARTURL
,DATASHEET_URL
,IMAGEURL "CONCAT('disti118_',:IMAGEURL)"
,FILLER1
,FILLER2
,PARTTITLE
,filler5
,PARTDESCRIPTION2 CHAR(4000)  
,FILLER3
,MINORDERQUANTITY
,FILLER4
,COUNTRYOFORIGIN
,filler6
,filler7
,filler8 CHAR(1000) "SUBSTR(:filler8,1,299)"
,filler9
,filler10
,PARTDESCRIPTION1 CHAR(4000) "SUBSTR((REPLACE(REPLACE(REPLACE(REPLACE(:PARTDESCRIPTION2,'||||','|'),'|||','|'),'||','|'),'|','<br>')||' '||:PARTDESCRIPTION1),1,3999)"
,ACTIVE CONSTANT 'Y'																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																					
)
