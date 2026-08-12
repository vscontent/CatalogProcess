LOAD DATA
INFILE 'K:\catalog\TeleDynamics\data\teledynamics.txt'				---FILE name and path which needs to load into database
APPEND
INTO TABLE distpart_staging							---Table name to load above file
FIELDS TERMINATED BY '\t'  trailing nullcols
(
DISTRIBUTORID CONSTANT 86
,MANUFACTURERPART
,PARTTITLE
,QUANTITYONHAND "nvl(trim(replace(translate(trim(replace(replace(:QUANTITYONHAND,'lbs',''),'lb','')),'ABCDEFGHIJKLMNOPQRSTUVWXYZn/a/','*'),'*','')),0)"
,UPC
,PARTWEIGHT
,COST
,MSRP
,FILLER2
,MANUFACTURERNAME
,GROUPNAME
,CATEGORYNAME
,PARTLENGTH "nvl(trim(replace(translate(trim(replace(replace(:PARTLENGTH,'inch',''),'in','')),'ABCDEFGHIJKLMNOPQRSTUVWXYZn/a/','*'),'*','')),0)"
,PARTWIDTH "nvl(trim(replace(translate(trim(replace(replace(:PARTWIDTH,'inch',''),'in','')),'ABCDEFGHIJKLMNOPQRSTUVWXYZn/a/','*'),'*','')),0)"
,PARTHEIGHT "nvl(trim(replace(translate(trim(replace(replace(:PARTHEIGHT,'inch',''),'in','')),'ABCDEFGHIJKLMNOPQRSTUVWXYZn/a/','*'),'*','')),0)"
,ACTIVE "decode(:ACTIVE,'Discontinued','N','Y')"
,IMAGEURL
,FILLER3
,PARTDESCRIPTION1 char(3999)
,DISTRIBUTORSKU "(:MANUFACTURERPART)"
,PARTURL  "'disti86_' || :MANUFACTURERPART || '.jpg'"
)   
