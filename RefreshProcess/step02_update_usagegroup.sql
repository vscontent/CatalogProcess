
create index dist_product_usagetype1 	on dist_product (upper(partdescription))  nologging tablespace TS_INDX_NEW;
create index dist_product_usagetype2 	on dist_product (upper(vendorname)) nologging tablespace TS_INDX_NEW ;	

-- 9-COSTCO
update dist_product set usagegroup = '9-COSTCO', usageflag = 'NO'
where upper(vendorname) like '%COSTCO%' or upper(partdescription) like '%COSTCO%';
	
-- 9-DOTCOM
update dist_product set usagegroup = '9-DOTCOM', usageflag = 'NO'
where 
(upper(partdescription) like '%BUY.COM%'
OR upper(partdescription) like '%BUYNOW.COM%'
OR upper(partdescription) like '%ONVIA.COM%'
OR upper(partdescription) like '%HARDWARESTREET.COM%'
OR upper(partdescription) like '%SHOP.COM%'
OR upper(partdescription) like '%SHOPPING.COM%'
OR upper(partdescription) like '%COMPUSA%'
OR upper(partdescription) like '%COMP %USA%'
);

-- 9-OEM

update dist_product set usagegroup = '9-OEM', usageflag = 'VAR'
where 
(upper(vendorname) like '% OEM' 
OR upper(vendorname) like '% OEM %'
OR upper(vendorname) like '%(OEM)%'
);

update dist_product set usagegroup = '9-OEM', usageflag = 'VAR'
where upper(partdescription) like '%OEM%';

-- 9-SPL
update dist_product set usagegroup = '9-SPL', usageflag = 'NO'
where (upper(partdescription) like '%ONLY CUSTOMER#%'
OR upper(partdescription) like '%ONLY CUSTOMER #%'
OR upper(partdescription) like '%ONLY FOR CUSTOMER#%'
);
COMMIT;

update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%NOT FOR RESALE%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'NFR %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'NFR:%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'NFR-%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% NFR %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% NFR';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%-NFR';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%NFR-%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%-NFR%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% NFR.';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'DEMO %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'DEMO:%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'DEMO-%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% DEMO %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% DEMO';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%-DEMO';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%DEMO-%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%-DEMO%' OR UPPER(MANUFACTURERPART) like '%-DEMO';

update dist_product set usagegroup = '5-NFR', usageflag = 'VAR'
where (UPPER(partdescription) like '%DEMO%' OR upper(manufacturerpart) like '%DEMO%') or
(upper(manufacturerpart) like '%RATLXDEMO%'  or upper(manufacturerpart) like '%DEMO/%');
COMMIT;

update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%*DEMO%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'DEMO/%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%(DEMO)%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%DEMONSTRATION%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'EVAL %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(vendorname) like 'SUN%EVAL%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like 'EVALUATE %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% EVAL %';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '% EVAL';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%EVALUATION%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%EVAL/%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%/EVAL%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%(EVAL%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%)EVAL%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%EVAL(%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%-EVAL%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%EVAL-%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%DAYEVAL%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%VARPAK%';
update dist_product set usagegroup = '5-NFR', usageflag = 'VAR' where upper(partdescription) like '%VAR PROG%';
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(vendorname) like '%EXP LA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(vendorname) like '%LATIN AMERICA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(vendorname) like '%LATIN AMERICA%' and distributorid not in (21,51,11,61,87,83,66);
COMMIT;

update dist_product set usagegroup = '1-LA', usageflag = 'ALL'
where upper(vendorname) like '%LA'
and upper(partdescription) like 'INTL%';

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(vendorname) like '% LA' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL',usageflag = 'ALL'
where upper(partdescription) like '%LATIN AMERICA%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '1-LA', usageflag = 'ALL' where upper(vendorname) like '% LA %';

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where vendorname like '% LA/C' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like 'INTL %' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like 'INTL.%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '% INTL %' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '% INTL' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%INTL'
and upper(partdescription) not like '%US/INTL' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '% INTL-%' and distributorid not in (21,51,11,61,87,83,66);
COMMIT;

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%220VAC%'
and upper(partdescription) not like '%110%'
and upper(partdescription) not like '%100%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(vendorname) like '% EXP %' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(vendorname) like '% EXP' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%EUROPE%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%CHINA%' and distributorid not in (15,21,51,11,61,87,83,66);
COMMIT;

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%ASIA%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%KOREA%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%JAPAN%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL'
where upper(partdescription) like '%TAIWAN%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-SECOND SOURCE', usageflag = 'VAR'
where upper(partdescription) like '%SECOND%SOURCE%';

update dist_product set usagegroup = '5-SECOND SOURCE', usageflag = 'VAR'
where upper(vendorname) like '%SECOND%SOURCE%';
COMMIT;

update dist_product set usagegroup = '5-DISTRIBUTOR', usageflag = 'VAR'
where upper(partdescription) like '%INGRAM%'
or upper(partdescription) like '%MERISEL%'
or upper(partdescription) like '%TECHDATA%'
or upper(partdescription) like '%PINACOR%'
or upper(partdescription) like '%SYNNEX%';

update dist_product set usagegroup = '5-DISTRIBUTOR', usageflag = 'VAR'
where upper(vendorname) like '%INGRAM%'
or upper(vendorname) like '%MERISEL%'
or upper(vendorname) like '%TECHDATA%'
or upper(vendorname) like '%PINACOR%'
or upper(vendorname) like '%SYNNEX%'
or upper(vendorname) like 'D ' || '&' || ' H';

update dist_product set usagegroup = '5-DIRECT SHIP', usageflag = 'VAR'
where upper(partdescription) like '%DIRECT %SHIP%' or upper(partdescription) like '%/SHIP ONLY CALL%';

update dist_product set usagegroup = '5-NORET DISC', usageflag = 'ALL'
where  upper(partdescription) like '%NO RET%';
COMMIT;

update dist_product d set usagegroup = '5-NORET DISC', usageflag = 'ALL'
where d.distributorid=1 and exists(select 1 from distpart_staging  ds where ds.DISTRIBUTORSKU=d.sku
 and ds.MANUFACTURERPART=d.MANUFACTURERPART and ds. distributorid=1 and ds.RETURNALLOWED='N');
 
update dist_product set usagegroup = '5-NORET DISC', usageflag = 'VAR'
where upper(partdescription) like '%NO%DISCOUNT%';

update dist_product set usagegroup ='5-GOVT' , usageflag = 'ALL' where manufacturerpart like '%GOV%' AND usagegroup='0-REGULAR' and distributorid not in(1,2,15,50) ;

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR'
where upper(partdescription) like 'GOVT %' or upper(partdescription) like '%/GOV%' or
upper(partdescription) like '%/GOV T%' and distributorid not in(1,2,15,50);
COMMIT;

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(partdescription) like '% GOVT %' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(vendorname) like '% GOVT' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(vendorname) like '% GOVT %' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(MANUFACTURERPART) like '%GOV%' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(vendorname) like '%GOVERNMENT%' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(partdescription) like '%GOVT%' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(partdescription) like '%GOVERN%' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(partdescription) like '%/GOV%' or upper(partdescription) like '%,GOV%' ;

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(vendorname) like '% GOV' and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR' where upper(partdescription) like '% GOV %' and distributorid not in(1,2,15,50);
COMMIT;

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR'
where (upper(partdescription) like '%GOV.%'
or upper(partdescription) like '%(GOV %'
or upper(partdescription) like '%GOV/%'
or upper(partdescription) like '% GOV') and distributorid not in(1,2,15,50);

update dist_product set usagegroup = '5-GOVT', usageflag = 'VAR'
where upper(partdescription) like 'GOV %' and distributorid not in(1,2,15,50)
 ;
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL'
where upper(partdescription) like 'PROMO %' or upper(partdescription) like '%Promo,%'
or partdescription like '%Promo,%' ;
COMMIT;

update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMO %';
                        
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '% REBATE%';
                        
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMO,%';

update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMO';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like 'PROMO%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMOTION%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMO-%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMO,%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where UPPER(vendorname) like '%PROMO%'  and usagegroup='0-REGULAR';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(manufacturerpart) like '%PROMO%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMO.%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%(PROMO)%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '% PROMO/%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMOPACK%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%PROMOTE KIT%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%BUY % FREE%';
                                                
update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%FREE %IF% AUT%';
COMMIT;

update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL'
where 
(upper(partdescription) like '% FREE %'
or upper(partdescription) like 'FREE %'
or upper(partdescription) like '% FREE')
and upper(partdescription) not like '%FREE STAND%'
and upper(partdescription) not like '%HANDS FREE%'
and upper(partdescription) not like '%HAND FREE%'
and upper(partdescription) not like '%HOME FREE%'
and upper(partdescription) not like '%LINT FREE%'
and upper(partdescription) not like '%WARRANTY%';
COMMIT;

update dist_product set usagegroup = '2-PROMO', usageflag = 'ALL' where upper(partdescription) like '%W/FREE %';
update dist_product set usagegroup = '1-SPECIALS', usageflag = 'ALL' where upper(partdescription) like '%SPECIALS%';
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%EXP LA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%LATIN AMERICA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%LATIN AMERICA%' and distributorid not in (21,51,11,61,87,83,66);
COMMIT;

update dist_product set usagegroup = '1-LA', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%LA' OR upper(MANUFACTURERPART) like 'INTL%';

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% LA' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL',usageflag = 'ALL' where upper(MANUFACTURERPART) like '%LATIN AMERICA%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '1-LA', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% LA %';

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where MANUFACTURERPART like '% LA/C' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like 'INTL %' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like 'INTL.%' and distributorid not in (21,51,11,61,87,83,66);
COMMIT;

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% INTL %' or partdescription like '%International%' 
or partdescription like '%Intl%' or partdescription like '%Intl Eur%' or upper(partdescription) like '%INTL(%' or upper(partdescription) like '%INTL%'
and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% INTL' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%INTL' and upper(MANUFACTURERPART) not like '%US/INTL' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% INTL-%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%220VAC%'
and upper(MANUFACTURERPART) not like '%110%' and upper(MANUFACTURERPART) not like '%100%' and distributorid not in (21,51,11,61,87,83,66);

update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% EXP %' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '% EXP' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%EUROPE%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%CHINA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%ASIA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%KOREA%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%JAPAN%' and distributorid not in (21,51,11,61,87,83,66);
update dist_product set usagegroup = '5-INTERNATIONAL', usageflag = 'ALL' where upper(MANUFACTURERPART) like '%TAIWAN%' and distributorid not in (21,51,11,61,87,83,66);
COMMIT;

update dist_product set usagegroup = '1-DELL ONLY', usageflag = 'VAR' where (UPPER(partdescription) like '% DELL ONLY %' or UPPER(partdescription) like '%DELL ONLY %');

update dist_product set usagegroup = '1-CDW ONLY', usageflag = 'VAR' where (UPPER(partdescription) like '% CDW ONLY %' or UPPER(partdescription) like '%CDW ONLY %');

update dist_product set usagegroup = '1-COMPUSA ONLY', usageflag = 'VAR' where (upper(partdescription) like '%COMPUSA ONLY%') or (UPPER(partdescription) like '% COMPUSA %');
COMMIT;

UPDATE dist_product SET usagegroup = '1-GSA', usageflag = 'VAR' where (UPPER(partdescription) like '% GSA %' or UPPER(partdescription) like '%GSA %') and distributorid not in(1,2,15,50);
update dist_product set usagegroup = '1-LEVEL A', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL A %' or UPPER(partdescription) like '%LEVEL A %');
UPDATE dist_product SET usagegroup = '1-LEVEL B', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL B %' or UPPER(partdescription) like '%LEVEL B %');
UPDATE dist_product SET usagegroup = '1-LEVEL C', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL C %' or UPPER(partdescription) like '%LEVEL C %');
UPDATE dist_product SET usagegroup = '1-LEVEL D', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL D %' or UPPER(partdescription) like '%LEVEL D %');
UPDATE dist_product SET usagegroup = '1-LEVEL E', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL E %' or UPPER(partdescription) like '%LEVEL E %');
UPDATE dist_product SET usagegroup = '1-LEVEL F', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL F %' or UPPER(partdescription) like '%LEVEL F %');
UPDATE dist_product SET usagegroup = '1-LEVEL G', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL G %' or UPPER(partdescription) like '%LEVEL G %');
UPDATE dist_product SET usagegroup = '1-LEVEL H', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL H %' or UPPER(partdescription) like '%LEVEL H %');
UPDATE dist_product SET usagegroup = '1-LEVEL I', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL I %' or UPPER(partdescription) like '%LEVEL I %');
UPDATE dist_product SET usagegroup = '1-LEVEL J', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL J %' or UPPER(partdescription) like '%LEVEL J %');
UPDATE dist_product SET usagegroup = '1-LEVEL K', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL K %' or UPPER(partdescription) like '%LEVEL K %');
UPDATE dist_product SET usagegroup = '1-LEVEL L', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL L %' or UPPER(partdescription) like '%LEVEL L %');
UPDATE dist_product SET usagegroup = '1-LEVEL M', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL M %' or UPPER(partdescription) like '%LEVEL M %');
UPDATE dist_product SET usagegroup = '1-LEVEL N', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL N %' or UPPER(partdescription) like '%LEVEL N %');
COMMIT;
UPDATE dist_product SET usagegroup = '1-LEVEL O', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL O %' or UPPER(partdescription) like '%LEVEL O %');
UPDATE dist_product SET usagegroup = '1-LEVEL P', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL P %' or UPPER(partdescription) like '%LEVEL P %');
UPDATE dist_product SET usagegroup = '1-LEVEL Q', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL Q %' or UPPER(partdescription) like '%LEVEL Q %');
UPDATE dist_product SET usagegroup = '1-LEVEL R', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL R %' or UPPER(partdescription) like '%LEVEL R %');
UPDATE dist_product SET usagegroup = '1-LEVEL S', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL S %' or UPPER(partdescription) like '%LEVEL S %');
UPDATE dist_product SET usagegroup = '1-LEVEL T', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL T %' or UPPER(partdescription) like '%LEVEL T %');
UPDATE dist_product SET usagegroup = '1-LEVEL U', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL U %' or UPPER(partdescription) like '%LEVEL U %');
UPDATE dist_product SET usagegroup = '1-LEVEL V', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL V %' or UPPER(partdescription) like '%LEVEL V %');
UPDATE dist_product SET usagegroup = '1-LEVEL W', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL W %' or UPPER(partdescription) like '%LEVEL W %');
UPDATE dist_product SET usagegroup = '1-LEVEL X', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL X %' or UPPER(partdescription) like '%LEVEL X %');
UPDATE dist_product SET usagegroup = '1-LEVEL Y', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL Y %' or UPPER(partdescription) like '%LEVEL Y %');
UPDATE dist_product SET usagegroup = '1-LEVEL Z', usageflag = 'VAR' where (UPPER(partdescription) like '% LEVEL Z %' or UPPER(partdescription) like '%LEVEL Z %');
UPDATE dist_product SET usagegroup = '1-LICENSES', usageflag = 'VAR' where (UPPER(partdescription) like '% LIC/MNT %' or UPPER(partdescription) like '%LIC/MNT %') and distributorid not in(1,2,15,50);
UPDATE dist_product SET usagegroup = '2-LICENSES', usageflag = 'VAR' where (UPPER(partdescription) like '% LIC/SA %' or UPPER(partdescription) like '%LIC/SA %') and distributorid not in(1,2,15,50);
UPDATE dist_product SET usagegroup='5-NFR', usageflag='VAR' where upper(manufacturerpart) like '%DEMO' and usagegroup='0-REGULAR' and usageflag='ALL';
COMMIT;

update dist_product set usagegroup='0-REGULAR', usageflag = 'ALL'  
where manufacturerpart = '45012' and distributorid in (1,50,100000);

UPDATE dist_product SET usagegroup = '7-CTO', usageflag = 'VAR'
WHERE upper(' '||partdescription||' ') like '% CTO %' ;

UPDATE dist_product SET usagegroup = '6-REMANUFACTURED', usageflag = 'VAR'
WHERE ( upper(vendorname) like '%REMAN%' or upper(partdescription) like '%REMAN%') ;

UPDATE dist_product SET usagegroup = '6-REMANUFACTURED', usageflag = 'VAR'
WHERE manufacturerid=11341 AND ( upper(vendorname) like '%REM AN%' or upper(partdescription) like '%REM AN%') ;

UPDATE dist_product d SET usagegroup = '6-REMANUFACTURED', usageflag = 'VAR'
WHERE distributorid=94 AND EXISTS(SELECT 1 FROM product_content WHERE provider_id=94 AND product_condition='Remanufactured' 
AND manufacturerpart=d.manufacturerpart AND manufacturerid=d.manufacturerid);
COMMIT;


 UPDATE dist_product d SET  usagegroup = '5-REFURBISHED', usageflag = 'VAR'
WHERE EXISTS(SELECT 1 FROM sx_part_org WHERE SYNNEXSKU=d.sku AND  SUBSTR(SOURCEFLAG,2,1)='Y') AND distributorid=15;

UPDATE dist_product  SET usagegroup = '5-REFURBISHED', usageflag = 'VAR' WHERE manufacturerid in (156,395) AND manufacturerpart LIKE '%-RF';
UPDATE dist_product  SET usagegroup = '5-REFURBISHED', usageflag = 'VAR' where manufacturerpart LIKE '%-RF' and usagegroup <> '5-REFURBISHED';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(vendorname) like '%REFURB%';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(vendorname) like '%RECERTIFIED%';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '%REFURB%' ;
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '%RFRBD%';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '%RECERTIFIED%';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '% REPROCESS %';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '%SALVAGE %';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '%OPEN BOX%';
update dist_product set usagegroup = '5-REFURBISHED', usageflag = 'VAR' where upper(partdescription) like '%RENEWED%';

COMMIT;

update DIST_PRODUCT set usagegroup = '5-NFR', usageflag = 'VAR'
WHERE upper(vendorname) like '%NOT FOR RESALE%' OR
upper(vendorname) like 'NFR %' OR
upper(vendorname) like 'NFR:%' OR
upper(vendorname) like 'NFR-%' OR
upper(vendorname) like '% NFR %' OR
upper(vendorname) like '% NFR' OR
upper(vendorname) like '%-NFR' OR
upper(vendorname) like '%NFR-%' OR
upper(vendorname) like '%-NFR%' OR
upper(vendorname) like '% NFR.' OR
upper(vendorname) like 'DEMO %' OR
upper(vendorname) like 'DEMO:%' OR
upper(vendorname) like 'DEMO-%' OR
upper(vendorname) like '% DEMO %' OR
upper(vendorname) like '% DEMO' OR
upper(vendorname) like '%-DEMO' OR
upper(vendorname) like '%DEMO-%' OR
upper(vendorname) like '%-DEMO%'or
UPPER(vendorname) like '%DEMO%' ; 
commit;


update DIST_PRODUCT  set usagegroup = '2-PROMO', usageflag = 'ALL'
WHERE
upper(VENDORNAME) like '%PROMO %' OR
upper(VENDORNAME) like '% REBATE%' OR
upper(VENDORNAME) like '%PROMO,%' OR
upper(VENDORNAME) like '%PROMO ' OR
upper(VENDORNAME) like '%PROMOTION%' OR
upper(VENDORNAME) like '%PROMO-%' OR
upper(VENDORNAME) like '%PROMO,%' OR
upper(VENDORNAME) like '%(PROMO)%' OR
upper(VENDORNAME) like '% PROMO/%' OR
upper(VENDORNAME) like '%PROMOPACK%' OR
upper(VENDORNAME) like '%PROMOTE KIT%' OR
upper(VENDORNAME) like '%BUY % FREE%' OR
upper(VENDORNAME) like '%FREE %IF% AUT%' ;
commit;


update dist_product set usagegroup = '1-LEVEL A', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL A %' or UPPER(vendorname) like '%LEVEL A %');
UPDATE dist_product SET usagegroup = '1-LEVEL B', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL B %' or UPPER(vendorname) like '%LEVEL B %');
UPDATE dist_product SET usagegroup = '1-LEVEL C', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL C %' or UPPER(vendorname) like '%LEVEL C %');
UPDATE dist_product SET usagegroup = '1-LEVEL D', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL D %' or UPPER(vendorname) like '%LEVEL D %');
UPDATE dist_product SET usagegroup = '1-LEVEL E', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL E %' or UPPER(vendorname) like '%LEVEL E %');
UPDATE dist_product SET usagegroup = '1-LEVEL F', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL F %' or UPPER(vendorname) like '%LEVEL F %');
UPDATE dist_product SET usagegroup = '1-LEVEL G', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL G %' or UPPER(vendorname) like '%LEVEL G %');
UPDATE dist_product SET usagegroup = '1-LEVEL H', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL H %' or UPPER(vendorname) like '%LEVEL H %');
UPDATE dist_product SET usagegroup = '1-LEVEL I', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL I %' or UPPER(vendorname) like '%LEVEL I %');
UPDATE dist_product SET usagegroup = '1-LEVEL J', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL J %' or UPPER(vendorname) like '%LEVEL J %');
UPDATE dist_product SET usagegroup = '1-LEVEL K', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL K %' or UPPER(vendorname) like '%LEVEL K %');
UPDATE dist_product SET usagegroup = '1-LEVEL L', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL L %' or UPPER(vendorname) like '%LEVEL L %');
UPDATE dist_product SET usagegroup = '1-LEVEL M', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL M %' or UPPER(vendorname) like '%LEVEL M %');
UPDATE dist_product SET usagegroup = '1-LEVEL N', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL N %' or UPPER(vendorname) like '%LEVEL N %');
COMMIT;
UPDATE dist_product SET usagegroup = '1-LEVEL O', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL O %' or UPPER(vendorname) like '%LEVEL O %');
UPDATE dist_product SET usagegroup = '1-LEVEL P', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL P %' or UPPER(vendorname) like '%LEVEL P %');
UPDATE dist_product SET usagegroup = '1-LEVEL Q', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL Q %' or UPPER(vendorname) like '%LEVEL Q %');
UPDATE dist_product SET usagegroup = '1-LEVEL R', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL R %' or UPPER(vendorname) like '%LEVEL R %');
UPDATE dist_product SET usagegroup = '1-LEVEL S', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL S %' or UPPER(vendorname) like '%LEVEL S %');
UPDATE dist_product SET usagegroup = '1-LEVEL T', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL T %' or UPPER(vendorname) like '%LEVEL T %');
UPDATE dist_product SET usagegroup = '1-LEVEL U', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL U %' or UPPER(vendorname) like '%LEVEL U %');
UPDATE dist_product SET usagegroup = '1-LEVEL V', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL V %' or UPPER(vendorname) like '%LEVEL V %');
UPDATE dist_product SET usagegroup = '1-LEVEL W', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL W %' or UPPER(vendorname) like '%LEVEL W %');
UPDATE dist_product SET usagegroup = '1-LEVEL X', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL X %' or UPPER(vendorname) like '%LEVEL X %');
UPDATE dist_product SET usagegroup = '1-LEVEL Y', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL Y %' or UPPER(vendorname) like '%LEVEL Y %');
UPDATE dist_product SET usagegroup = '1-LEVEL Z', usageflag = 'VAR' where (UPPER(vendorname) like '% LEVEL Z %' or UPPER(vendorname) like '%LEVEL Z %');
commit;

update DIST_PRODUCT SET usagegroup = '5-REFURBISHED', usageflag = 'VAR'
WHERE
upper(VENDORNAME) like '%REFURB%' OR
upper(VENDORNAME) like '%RFRBD%' OR
upper(VENDORNAME) like '%RECERTIFIED%' OR
upper(VENDORNAME) like '% REPROCESS %' OR
upper(VENDORNAME) like '%SALVAGE %' OR
upper(VENDORNAME) like '%OPEN BOX%' ; 
commit;


update DIST_PRODUCT set usagegroup = '9-OEM', usageflag = 'VAR'
where upper(vendorname) like '%OEM%'; 
commit;


update DIST_PRODUCT  SET usagegroup = '7-CTO', usageflag = 'VAR'
WHERE
upper(' '||VENDORNAME||' ') like '% CTO %' ; 
commit;

update DIST_PRODUCT set usagegroup = '5-DIRECT SHIP', usageflag = 'VAR' WHERE
upper(vendorname) like '%DIRECT %SHIP%' or upper(vendorname) like '%/SHIP ONLY CALL%';  
commit;


update dist_product set  usagegroup = '0-REGULAR', usageflag = 'ALL' where usagegroup is null;

update dist_product set usagegroup = '0-REGULAR', usageflag = 'ALL' where sku='F59076' and distributorid=2;

UPDATE dist_product dp set usagegroup='3-Branch Only', usageflag = 'VAR' WHERE distributorid=89 AND EXISTS
(SELECT 1 FROM distpart_staging ds WHERE ds.distributorid=89 AND ds.DISTRIBUTORSKU=dp.sku
AND filler3='BRA');

UPDATE dist_product dp set USAGEGROUP='4-Temporary', usageflag = 'VAR' WHERE distributorid=89 AND EXISTS
(SELECT 1 FROM distpart_staging ds WHERE ds.distributorid=89 AND ds.DISTRIBUTORSKU=dp.sku
AND filler3='TEM');
COMMIT;

-- UPDATE dist_product a SET a.usagegroup=(select b.usagegroup from dist_product b  where b.manufacturerid=5437 and  b.distributorid=79
-- and a.MANUFACTURERPART=b.MANUFACTURERPART)
-- where a.manufacturerid=5437 and a.distributorid not in(79);
-- commit;

UPDATE dist_product a
SET a.usagegroup = (
    SELECT b.usagegroup
    FROM dist_product b
    WHERE b.manufacturerid = 5437
      AND b.distributorid = 79
      AND a.MANUFACTURERPART = b.MANUFACTURERPART and rownum<2)
WHERE EXISTS (SELECT 1
      FROM dist_product b
      WHERE b.manufacturerid = 5437
      AND b.distributorid = 79
      AND a.MANUFACTURERPART = b.MANUFACTURERPART )
      AND a.manufacturerid = 5437
      AND a.distributorid NOT IN (79);
COMMIT;	  

update DIST_PRODUCT s1 SET usagegroup='99-XCLUDE_IN_STORE',usageflag='ALL'
WHERE exists (SELECT 1 FROM sehi_exclude s2
        WHERE s1.manufacturerpart = s2.MANUFACTURERPART
        AND S1.manufacturerid=S2.manufacturerid) ;
COMMIT;

update dist_product set usagegroup = '1-DELL ONLY',USAGEFLAG='VAR'
where upper(manufacturerpart) like 'DELL%' AND  MANUFACTURERID!=1109 ;
COMMIT;

update DIST_PRODUCT  SET usagegroup='99-XCLUDE_IN_STORE'
WHERE manufacturerid=3233;
COMMIT;

DROP INDEX dist_product_usagetype1 ;
DROP INDEX dist_product_usagetype2 ;

quit;