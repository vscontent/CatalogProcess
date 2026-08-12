LOAD DATA
INFILE 'K:\catalog\ACMTechnologies\data\Product_Model.txt'				---FILE name and path which needs to load into database
truncate
INTO TABLE product_model							---Table name to load above file
FIELDS TERMINATED BY "\t" optionally enclosed by '"' trailing nullcols
(
ACM "trim(:ACM)"
,modelno "trim(:modelno)"
,brand "trim(:brand)"
 )