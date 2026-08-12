LOAD DATA 
INFILE 'k:\catalog\techdatacanada\data\prodaux.txt'
INTO table td_ca_spec
truncate
FIELDS TERMINATED BY "	" OPTIONALLY ENCLOSED BY '~'
trailing nullcols
(TD_PART,SHIPWGTH nullif shipwgth='',MODELNAME nullif MODELNAME='',SERIESNAME nullif SERIESNAME='',PLATFORM  nullif PLATFORM='',MEDIA  nullif MEDIA='',SHIPDIMEN  nullif SHIPDIMEN='')
