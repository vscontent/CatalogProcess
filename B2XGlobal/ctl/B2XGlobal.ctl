LOAD DATA
INFILE 'K:\catalog\B2XGlobal\data\B2XGlobal.csv'				
APPEND
INTO TABLE distpart_staging						
FIELDS TERMINATED BY ','   optionally enclosed by '"' trailing nullcols
(
 DISTRIBUTORID CONSTANT 56
,MANUFACTURERPART
,PARTTITLE
,MANUFACTURERNAME
,COST
,QUANTITYONHAND	
,GROUPNAME
,PARTWEIGHT
,PARTLENGTH
,PARTWIDTH
,PARTHEIGHT
,distributorsku ":manufacturerpart"
,ACTIVE CONSTANT 'Y'
)   
  
     

     


  
 

 
