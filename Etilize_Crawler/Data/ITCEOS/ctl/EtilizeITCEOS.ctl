LOAD DATA
INFILE 'K:\Etilize_Crawler\Data\ITCEOS\EtilizeITCEOS.csv'
TRUNCATE
INTO TABLE etilize_available_mfrpart
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(manufacturerid,manufacturerpart
)

