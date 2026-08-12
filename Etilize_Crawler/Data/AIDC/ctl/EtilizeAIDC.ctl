LOAD DATA
INFILE 'K:\Etilize_Crawler\Data\AIDC\EtilizeAIDC.csv'
APPEND
INTO TABLE etilize_available_mfrpart
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(manufacturerid,manufacturerpart
)

