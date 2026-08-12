LOAD DATA
INFILE 'k:\catalog\compaqd\data\compaqd.txt'
truncate
INTO TABLE cq_PART
fields terminated by "	" 
trailing nullcols
(
COMPAQDSKU ,              MANUFACTURERPART ,
DESCRIPTION ,             MFGCODE   ,           
MFGNAME ,            CATEGORYCODE ,         
CATDESCR   ,            CLASSCODE  ,            
CLASSDESCR ,            STOCKCODE  ,            
ACTCODE    ,            AVAILQTY   ,            
PRODWT     ,            INETPRICE  ,            
CUSTPRICE   
)           
