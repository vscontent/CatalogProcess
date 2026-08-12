LOAD DATA
INFILE 'K:\catalog\Clover\data\clover.txt' 
APPEND
INTO TABLE DISTPART_STAGING
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols 
(
DISTRIBUTORID CONSTANT 79
,MANUFACTURERPART
,DISTRIBUTORSKU CHAR(4000)"(:MANUFACTURERPART)"
,PARTTITLE CHAR(2000)  "decode(:PARTTITLE,'',:PARTDESCRIPTION1,:PARTTITLE)"
,GROUPNAME
,CATEGORYNAME
,MANUFACTURERNAME 
,COST 
,QUANTITYONHAND 
,PARTDESCRIPTION1 CHAR(4000)
,FILLER1
,UPC "decode(length(translate(:upc,'0123456789','*')),1,:upc,'')" 
,FILLER2
,REFERENCENUMBER1
,FILLER3
,OEM_Part_No FILLER
,SHIPWEIGHT "nvl(trim(replace(translate(upper(trim(replace(replace(replace(:SHIPWEIGHT,'lbs.',''),'lbs',''),'lb',''))),'ABCDEFGHIJKLMNOPQRSTUVWXYZ/#N/A/','*'),'*','')),0)"
,SHIPWIDTH  "nvl(trim(replace(translate(upper(trim(replace(replace(replace(:SHIPWIDTH,'..','.'),'in.',''),'in',''))),'ABCDEFGHIJKLMNOPQRSTUVWXYZ/#N/A','*'),'*','')),0)"
,SHIPHEIGHT "nvl(trim(replace(translate(upper(trim(replace(replace(replace(:SHIPHEIGHT,'..','.'),'in.',''),'in',''))),'ABCDEFGHIJKLMNOPQRSTUVWXYZ/#N/A','*'),'*','')),0)"
,SHIPLENGTH "nvl(trim(replace(translate(upper(trim(replace(replace(replace(:SHIPLENGTH,'..','.'),'in.',''),'in',''))),'ABCDEFGHIJKLMNOPQRSTUVWXYZ/#N/A','*'),'*','')),0)"
,PARTDESCRIPTION3_C1 CHAR(4000)
,IMAGEURL
,ACTIVE CONSTANT 'Y'
)