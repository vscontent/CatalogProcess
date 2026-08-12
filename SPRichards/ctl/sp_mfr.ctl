LOAD DATA
INFILE 'K:\catalog\SPRichards\data\manufacturer.txt'
TRUNCATE
INTO TABLE sp_mfr
FIELDS TERMINATED BY '\t'	trailing nullcols
(MFG_CD,MFG_NAME)
