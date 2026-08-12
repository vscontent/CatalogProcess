select 'start update usageflag process ' ,to_char(sysdate, 'DD MON YYYY hh:mi:ss') "." from dual;

/* INITIALIZE ----------------------------------------------------------------------------- */

	update distpart set usagetype = null, usagegroup = null, usageflag = null
	where usagetype is not null
	and distributorid = 2;
	commit;

/* COSTCO ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%COSTCO%', usagegroup = '9-COSTCO', usageflag = 'NO'
	where upper(vendorname) like '%COSTCO%' or upper(partdescription) like '%COSTCO%'
	and usagetype is null
	and distributorid = 2;

	commit;

/* OTHER EXCLUSIONS 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%BUY.COM%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%BUY.COM%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%BUYNOW.COM%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%BUYNOW.COM%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%ONVIA.COM%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%ONVIA.COM%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%HARDWARESTREET.COM%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%HARDWARESTREET.COM%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%SHOP.COM%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%SHOP.COM%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%SHOPPING.COM%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%SHOPPING.COM%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%COMPUSA%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%COMPUSA%'
	and usagetype is null
	and distributorid = 2;

	commit;

	update distpart set usagetype = '%COMP %USA%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%COMP %USA%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%OFFICE%DEPOT%', usagegroup = '9-DOTCOM', usageflag = 'NO'
	where upper(partdescription) like '%OFFICE%DEPOT%'
	and usagetype is null
	and distributorid = 2;
	commit;

/* OTHER EXCLUSIONS 2 ----------------------------------------------------------------------------- */

	update distpart set usagetype = 'NONE', usagegroup = '9-JUNK', usageflag = 'NO'
	where upper(manufacturerpart) like 'NONE'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'LABEL', usagegroup = '9-JUNK', usageflag = 'NO'
	where upper(manufacturerpart) like 'LABEL'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'KIT', usagegroup = '9-JUNK', usageflag = 'NO'
	where upper(manufacturerpart) like 'KIT'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'LENGTH=1', usagegroup = '9-JUNK', usageflag = 'NO'
	where length(manufacturerpart) = 1
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%NON%STOCK%', usagegroup = '9-JUNK', usageflag = 'NO'
	where upper(partdescription) like '%NON%STOCK%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%CREDIT%MEMO%', usagegroup = '9-JUNK', usageflag = 'NO'
	where upper(partdescription) like '%CREDIT%MEMO%'
	and usagetype is null
	and distributorid = 2;
	commit;

/* OTHER EXCLUSIONS 3 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '% OEM', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(vendorname) like '% OEM'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '% OEM %', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(vendorname) like '% OEM %'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%(OEM)%', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(vendorname) like '%(OEM)%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'OEM %', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(partdescription) like 'OEM %'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '% OEM', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(partdescription) like '% OEM'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '% OEM %', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(partdescription) like '% OEM %'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%,OEM%', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(partdescription) like '%,OEM%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%OEM#%', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(partdescription) like '%OEM#%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%xxOEMxx%', usagegroup = '9-OEM', usageflag = 'NO'
	where (upper(partdescription) like '% OEM,%'
	or upper(partdescription) like '%/OEM %'
	or upper(partdescription) like '% OEM/%')
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%xxOEMxx%', usagegroup = '9-OEM', usageflag = 'NO'
	where upper(partdescription) like '%OEM%'
	and usagetype is null
	and distributorid = 2;
	commit;

/* NFR 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%NOT FOR RESALE%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%NOT FOR RESALE%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'NFR %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'NFR %'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'NFR:%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'NFR:%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = 'NFR-%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'NFR-%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '% NFR %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% NFR %'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '% NFR', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% NFR'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%-NFR', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%-NFR'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%NFR-%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%NFR-%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '%-NFR%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%-NFR%'
	and usagetype is null
	and distributorid = 2;
	commit;

	update distpart set usagetype = '% NFR.', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% NFR.'
	and usagetype is null
	and distributorid = 2;
	commit;

/* NFR 2 ----------------------------------------------------------------------------- */

	update distpart set usagetype = 'DEMO %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'DEMO %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'DEMO:%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'DEMO:%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'DEMO-%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'DEMO-%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% DEMO %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% DEMO %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% DEMO', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% DEMO'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%-DEMO', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%-DEMO'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%DEMO-%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%DEMO-%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%-DEMO%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%-DEMO%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%*DEMO%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%*DEMO%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'DEMO/%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'DEMO/%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%(DEMO)%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%(DEMO)%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%DEMONSTRATION%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%DEMONSTRATION%'
	and usagetype is null and distributorid = 2;
	commit;

/* NFR 3 ----------------------------------------------------------------------------- */

	update distpart set usagetype = 'EVAL %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'EVAL %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'SUN%EVAL%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(vendorname) like 'SUN%EVAL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'EVALUATE %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like 'EVALUATE %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% EVAL %', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% EVAL %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% EVAL', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '% EVAL'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%EVALUATION%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%EVALUATION%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%EVAL/%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%EVAL/%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%/EVAL%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%/EVAL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%(EVAL%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%(EVAL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%)EVAL%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%)EVAL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%EVAL(%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%EVAL(%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%-EVAL%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%-EVAL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%EVAL-%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%EVAL-%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%DAYEVAL%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%DAYEVAL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%VARPAK%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%VARPAK%'
	and usagetype is null ;
	commit;

	update distpart set usagetype = '%VAR PROG%', usagegroup = '5-NFR', usageflag = 'VAR'
	where upper(partdescription) like '%VAR PROG%'
	and usagetype is null ;
	commit;

/* INTERNATIONAL 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%EXP LA%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '%EXP LA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%LATIN AMERICA%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '%LATIN AMERICA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%LATIN AMERICA%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '%LATIN AMERICA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%LA INTL%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '%LA'
	and upper(partdescription) like 'INTL%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% LA', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '% LA'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%LATIN AMERICA 2%', usagegroup = '5-INTERNATIONAL',
		usageflag = 'VAR'
	where upper(partdescription) like '%LATIN AMERICA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% LA %', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '% LA %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% LA/C', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where vendorname like '% LA/C'
	and usagetype is null and distributorid = 2;
	commit;

/* INTERNATIONAL 2 ----------------------------------------------------------------------------- */

	update distpart set usagetype = 'INTL %', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like 'INTL %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'INTL.%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like 'INTL.%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% INTL %', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '% INTL %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% INTL', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '% INTL'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%INTL %US/INTL', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%INTL'
	and upper(partdescription) not like '%US/INTL'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% INTL-%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '% INTL-%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%220VAC%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%220VAC%'
	and upper(partdescription) not like '%110%'
	and upper(partdescription) not like '%100%'
	and usagetype is null and distributorid = 2;
	commit;

/* INTERNATIONAL 3 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '% EXP %', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '% EXP %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% EXP', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(vendorname) like '% EXP'
	and usagetype is null and distributorid = 2;
	commit;

/* INTERNATIONAL 4 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%EUROPE%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%EUROPE%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%CHINA%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%CHINA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%ASIA%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%ASIA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%KOREA%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%KOREA%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%JAPAN%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%JAPAN%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%TAIWAN%', usagegroup = '5-INTERNATIONAL', usageflag = 'VAR'
	where upper(partdescription) like '%TAIWAN%'
	and usagetype is null and distributorid = 2;
	commit;

/* SECOND SOURCE 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%SECOND%SOURCE% 1', usagegroup = '5-SECOND SOURCE', usageflag = 'VAR'
	where upper(partdescription) like '%SECOND%SOURCE%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%SECOND%SOURCE% 2', usagegroup = '5-SECOND SOURCE', usageflag = 'VAR'
	where upper(vendorname) like '%SECOND%SOURCE%'
	and usagetype is null and distributorid = 2;
	commit;

/* DISTRIBUTOR SOURCED 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%DISTY% 1', usagegroup = '5-DISTRIBUTOR', usageflag = 'VAR'
	where upper(partdescription) like '%INGRAM%'
	or upper(partdescription) like '%MERISEL%'
	or upper(partdescription) like '%TECHDATA%'
	or upper(partdescription) like '%PINACOR%'
	or upper(partdescription) like '%SYNNEX%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%DISTY% 2', usagegroup = '5-DISTRIBUTOR', usageflag = 'VAR'
	where upper(vendorname) like '%INGRAM%'
	or upper(vendorname) like '%MERISEL%'
	or upper(vendorname) like '%TECHDATA%'
	or upper(vendorname) like '%PINACOR%'
	or upper(vendorname) like '%SYNNEX%'
	or upper(vendorname) like 'D ' || '&' || ' H'
	and usagetype is null and distributorid = 2;
	commit;

/* DIRECT SHIP 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%DIRECT %SHIP%', usagegroup = '5-DIRECT SHIP', usageflag = 'VAR'
	where upper(partdescription) like '%DIRECT %SHIP%'
	and usagetype is null and distributorid = 2;
	commit;

/* REFURBISHED REMANUFACTURED ----------------------------------------------------------------- */

	update distpart set usagetype = '%REFURBISHED%', usagegroup = '5-REFURBISHED', usageflag = 'VAR'
	where (upper(vendorname) like '%REFURB%'
	or upper(vendorname) like '%REMAN%')
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%REFURBISHED%', usagegroup = '5-REFURBISHED', usageflag = 'VAR'
	where (upper(partdescription) like '%REFURB%'
	or upper(partdescription) like '%REMAN%')
	and usagetype is null and distributorid = 2;
	commit;

/* NO RETURN & DISCOUNT ------------------------------------------------------------ */

	-- update distpart set usagetype = '%NO%RETURN%', usagegroup = '5-NORET DISC', usageflag = 'VAR'
	-- Changed on 03.29.2002 -- Viable Links : Such parts whould be available in Store
	update distpart set usagetype = '%NO%RETURN%', usagegroup = '5-NORET DISC', usageflag = 'ALL'
	where upper(partdescription) like '%NO%RETURN%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%NO%DISCOUNT%', usagegroup = '5-NORET DISC', usageflag = 'VAR'
	where upper(partdescription) like '%NO%DISCOUNT%'
	and usagetype is null and distributorid = 2;
	commit;

/* GOVT 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = 'GOVT %', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(partdescription) like 'GOVT %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% GOVT %', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(partdescription) like '% GOVT %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% GOVT', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(vendorname) like '% GOVT'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% GOVT %', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(vendorname) like '% GOVT %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%GOVERNMENT%', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(vendorname) like '%GOVERNMENT%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%GOVT%', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(partdescription) like '%GOVT%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%GOVERN%', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(partdescription) like '%GOVERN%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% GOV', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(vendorname) like '% GOV'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% GOV %', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(partdescription) like '% GOV %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%xxGOVxx%', usagegroup = '5-GOVT', usageflag = 'VAR'
	where (upper(partdescription) like '%GOV.%'
	or upper(partdescription) like '%(GOV %'
	or upper(partdescription) like '%GOV/%'
	or upper(partdescription) like '% GOV')
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'GOV %', usagegroup = '5-GOVT', usageflag = 'VAR'
	where upper(partdescription) like 'GOV %'
	and usagetype is null and distributorid = 2;
	commit;

/* PROMO 1 ----------------------------------------------------------------------------- */

	update distpart set usagetype = 'PROMO %', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like 'PROMO %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMO %', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMO %'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMO', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMO'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'PROMO%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like 'PROMO%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMOTION%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMOTION%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMO-%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMO-%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMO,%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMO,%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMO.%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMO.%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%(PROMO)%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%(PROMO)%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '% PROMO/%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '% PROMO/%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMOPACK%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMOPACK%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%PROMOTE KIT%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%PROMOTE KIT%'
	and usagetype is null and distributorid = 2;
	commit;

/* PROMO 2 ----------------------------------------------------------------------------- */

	update distpart set usagetype = '%BUY % FREE%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%BUY % FREE%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%FREE %IF% AUT%', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%FREE %IF% AUT%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = 'FREE not like', usagegroup = '2-PROMO', usageflag = 'ALL'
	where 
	(upper(partdescription) like '% FREE %'
	or upper(partdescription) like 'FREE %'
	or upper(partdescription) like '% FREE')
	and upper(partdescription) not like '%FREE STAND%'
	and upper(partdescription) not like '%HANDS FREE%'
	and upper(partdescription) not like '%HAND FREE%'
	and upper(partdescription) not like '%HOME FREE%'
	and upper(partdescription) not like '%LINT FREE%'
	and upper(partdescription) not like '%WARRANTY%'
	and usagetype is null and distributorid = 2;
	commit;

	update distpart set usagetype = '%W/FREE %', usagegroup = '2-PROMO', usageflag = 'ALL'
	where upper(partdescription) like '%W/FREE %'
	and usagetype is null and distributorid = 2;
	commit;

/* PROMO 3 ----------------------------------------------------------------------------- */
/* PREPARE THE MATFILE ............. */

/* ----------------------------------------------------------------------------- */

	update distpart dp set dp.usagetype = 'ms_ftp51', dp.usagegroup = '2-PROMO', dp.usageflag = 'ALL'
	where dp.distributorid = 11
	and (dp.usagegroup != '%PROMO' or dp.usagegroup is null)
	and exists (select 1 from ms_ftp51 mat where mat.matrl_stat_desc like 'Promo%'
			and dp.distributorsku = mat.matrl_nbr);
	commit;

/* OTHER EXCLUSIONS 4 ----------------------------------------------------------------------------- */

	update distpart dp set dp.usagetype = 'ms_ftp51', dp.usagegroup = '9-MS_FTP51',
			dp.usageflag = 'NO'
	where dp.distributorid = 11
	and not exists (select 1 from ms_ftp51 mat where dp.distributorsku = mat.matrl_nbr)
	and dp.vendorname not like '%MOCA%';
	commit;

/* OTHER EXCLUSIONS 5 ----------------------------------------------------------------------------- */

	update distpart dp set dp.usagetype = 'JUNK', dp.usagegroup = '9-JUNK',
			dp.usageflag = 'NO'
	where dp.manufacturerid is null
	or dp.manufacturerpart is null and distributorid = 2;
	commit;

/* UPDATE REGULAR ----------------------------------------------------------------------------- */
	set transaction use rollback segment bigroll1;

	update distpart set usagetype = 'REGULAR', usagegroup = '0-REGULAR', usageflag = 'ALL'
	where usagetype is null and distributorid = 2;
	commit;

	set transaction use rollback segment rb0;
