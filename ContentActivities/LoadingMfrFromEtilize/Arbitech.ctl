LOAD DATA
INFILE 'K:\catalog\ContentActivities\LoadingMfrFromEtilize\etmfr.txt'
truncate
INTO TABLE etilize_manufacturer
FIELDS TERMINATED BY '	'  optionally enclosed by '"' trailing nullcols
(
NAME,MANUFACTURERID
)

