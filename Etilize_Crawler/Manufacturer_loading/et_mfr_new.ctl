LOAD DATA
INFILE 'K:\Etilize_Crawler\Manufacturer_loading\manufacturer.txt'
TRUNCATE
INTO TABLE etilize_manufacturer
FIELDS TERMINATED BY  '\t' optionally enclosed by '"' trailing nullcols
(
MANUFACTURERID,
NAME,
ADDRESS1,
ADDRESS2,
CITY,
ZIP,
URL,
PHONE,
FAX,
COUNTRY,
STATE

)