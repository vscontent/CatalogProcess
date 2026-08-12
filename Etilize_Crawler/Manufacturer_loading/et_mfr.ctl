LOAD DATA
INFILE 'K:\Etilize_Crawler\Manufacturer_loading\Etilize_manufacturers.txt'
TRUNCATE
INTO TABLE etilize_manufacturer
FIELDS TERMINATED BY  '\t' optionally enclosed by '"' trailing nullcols
(
manufacturerid
,name
)