LOAD DATA 
INFILE 'K:\catalog\ingramcanada\data\price.txt' 
TRUNCATE INTO TABLE im_acs_ca
FIELDS TERMINATED BY '	' 
TRAILING NULLCOLS
(ACTIONFLAG,             
INGRAMSKU "trim(:INGRAMSKU)",
MANUFACTURERID,         
MANUFACTURERNAME,       
PARTDESCRIPTION1,        
PARTDESCRIPTION2,        
MSRP,                   
MANUFACTURERPART,       
WEIGHT,                 
UPC,                    
LENGTH,                 
WIDTH,                  
HEIGHT,                 
PRICEFLAG,              
COST,                   
SPLPRICEFLAG,           
AVAILABLEFLAG,          
STATUS,                 
ALLIANCEFLAG,           
CPUCODE,                
MEDIATPE,               
CATSUBCAT,              
ITEMRECEIPTFLAG,        
REBATEFLAG,             
SUBSTITUTEINGRAMSKU)
