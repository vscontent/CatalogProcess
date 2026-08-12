----STEP 2B

TRUNCATE TABLE mfrmapsugg;

drop SEQUENCE MfrMapSugg_Seq; 
create SEQUENCE MfrMapSugg_Seq START WITH 1;

create index dp_didmfr on dist_product(distributorid, vendorname) tablespace indx;
exec Ld_MfrMapSugg;
drop index dp_didmfr;

EXIT;
