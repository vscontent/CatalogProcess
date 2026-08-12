LOAD DATA 
INFILE 'K:\catalog\ZZZ_test\data\synnexmissingskus.csv' 
truncate
INTO TABLE synnex_prithvi
FIELDS TERMINATED BY ',' optionally enclosed by '"'
TRAILING NULLCOLS
(
MANUFACTURERPART,
SYNNEXSKU
)


