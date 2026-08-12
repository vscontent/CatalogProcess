select sysdate "Started at" from dual;
set timing on;

DROP TABLE product_master_prod;      

CREATE TABLE product_master_prod AS
SELECT * FROM product_master e WHERE EXISTS(SELECT 1 FROM dist_product WHERE partid=e.partid AND partid IS NOT NULL);

UPDATE product_master e SET lastmodifiedon=sysdate WHERE EXISTS(SELECT 1 FROM dist_product WHERE partid=e.partid AND partid IS NOT NULL);

COMMIT;

UPDATE product_master e SET isactive=0 WHERE NOT EXISTS(SELECT 1 FROM dist_product WHERE partid=e.partid AND partid IS NOT NULL);
COMMIT;

CREATE INDEX pm_prod_mfridsku ON product_master_prod(manufacturerid,manufacturersku)  nologging tablespace TS_INDX_NEW;
CREATE INDEX pm_prod_partid ON product_master_prod(partid)  nologging tablespace TS_INDX_NEW;

execute vs_etilize_content_load;
execute vs_et_product_content_load;
COMMIT;

EXECUTE vs_eu_drop_indexs('na_product_content');
TRUNCATE TABLE na_product_content;
INSERT INTO na_product_content
(PROVIDER_ID,MANUFACTURERPART,MANUFACTURERID,CATEGORY,SUBCATEGORY,DESCRIPTION,LONG_DESCRRIPTION,PRODUCT_CONDITION,UPC,UNSPSC,PART_HEIGHT,PART_WIDTH,PART_DEPTH,PART_WEIGHT,SHIP_HEIGHT,SHIP_WIDTH,SHIP_DEPTH,SHIP_WEIGHT,COO,IMAGE_NAME,ENTERED_ON,LASTUPDATED_ON,MANUFACTURERSKU)
SELECT ep.distributorid,ep.MANUFACTURERPART,ep.MANUFACTURERID
,(SELECT PARTGRP01 FROM cat_map_staging WHERE distid=es.distributorid AND DISTGRPNAME=es.groupname AND DISTCATNAME=es.categoryname AND rownum<2)
,(SELECT PARTCAT01 FROM cat_map_staging WHERE distid=es.distributorid AND DISTGRPNAME=es.groupname AND DISTCATNAME=es.categoryname AND rownum<2)
,(CASE WHEN es.distributorid in (2,21) THEN es.PartDescription1||' '||es.PartDescription2 ELSE  parttitle END)
,es.partdescription1,ep.usagegroup,es.UPC,es.unspsc_code,es.PARTHEIGHT,es.PARTWIDTH,es.PARTlength,es.PARTWEIGHT
,es.SHIPHEIGHT,es.SHIPWIDTH,es.SHIPlength,es.SHIPWEIGHT,es.countryoforigin,'' imageurl,sysdate,sysdate,ep.MANUFACTURERSKU
FROM distpart_staging es, dist_product ep
WHERE es.distributorid=ep.distributorid
AND es.distributorsku=ep.sku
AND NVL(ep.partid,0)>0;
COMMIT;
CREATE INDEX na_pc_mfridpart ON na_product_content(manufacturerid,manufacturerpart)  nologging tablespace TS_INDX_NEW;
CREATE INDEX na_pc_mfridsku ON na_product_content(manufacturerid,manufacturersku)  nologging tablespace TS_INDX_NEW;
EXECUTE vs_content_stamp_pm;

EXECUTE vs_eu_drop_indexs('na_product_content');
TRUNCATE TABLE na_product_content;
INSERT INTO na_product_content
(PROVIDER_ID,PROVIDER_PRODUCT_ID,MANUFACTURERPART,MANUFACTURERID,CATEGORY,SUBCATEGORY,MANUFACTURER_NAME,DESCRIPTION,LONG_DESCRRIPTION,PRODUCT_CONDITION,UPC,UNSPSC,PART_HEIGHT,PART_WIDTH,PART_DEPTH,PART_WEIGHT,SHIP_HEIGHT,SHIP_WIDTH,SHIP_DEPTH,SHIP_WEIGHT,COO,IMAGE_NAME,IMAGE_URL,KEYWORDS,ENTERED_ON,LASTUPDATED_ON,LARGE_IMAGE_NAME,LARGE_IMAGE_URL,MANUFACTURERSKU)
SELECT PROVIDER_ID,PROVIDER_PRODUCT_ID,MANUFACTURERPART,MANUFACTURERID,CATEGORY,SUBCATEGORY,MANUFACTURER_NAME,DESCRIPTION,LONG_DESCRRIPTION,PRODUCT_CONDITION,UPC,UNSPSC
,PART_HEIGHT,PART_WIDTH,PART_DEPTH,NVL(PART_WEIGHT,0),SHIP_HEIGHT,SHIP_WIDTH,SHIP_DEPTH,NVL(SHIP_WEIGHT,0)
,COO,IMAGE_NAME,IMAGE_URL,KEYWORDS,ENTERED_ON,LASTUPDATED_ON,LARGE_IMAGE_NAME,LARGE_IMAGE_URL,MANUFACTURERSKU
FROM product_content p WHERE EXISTS (SELECT 1 FROM product_master_prod WHERE manufacturerid=p.manufacturerid AND manufacturersku=p.manufacturersku);
COMMIT;

CREATE INDEX na_pc_mfridpart ON na_product_content(manufacturerid,manufacturerpart)  nologging tablespace TS_INDX_NEW;
CREATE INDEX na_pc_mfridsku ON na_product_content(manufacturerid,manufacturersku)  nologging tablespace TS_INDX_NEW;
EXECUTE vs_content_stamp_pm;

Execute upd_clover_parts;

UPDATE product_master_prod SET title=description WHERE title IS NULL;
COMMIT;

UPDATE product_master_prod SET productid=CASE WHEN USAGEGROUP='5-INTERNATIONAL' THEN -partid ELSE contentproductid END WHERE 1=1 AND contentproviderid=1;
COMMIT;

UPDATE product_master_prod SET productid=-partid WHERE 1=1 AND NVL(contentproviderid,0)!=1;
COMMIT;

DELETE  FROM product_master_prod WHERE NVL(productid,0)!=0 AND ROWID  NOT IN(
SELECT MAX(ROWID )FROM  product_master_prod WHERE NVL(productid,0)!=0 GROUP BY productid);
COMMIT;

UPDATE dist_product d SET productid=(SELECT productid FROM product_master_prod WHERE partid=d.partid);
COMMIT;

DROP TABLE part_longdescription;
create table part_longdescription as select * from (SELECT MANUFACTURERID,MANUFACTURERPART,USAGEGROUP,PARTDESCRIPTION, ROW_NUMBER()
                    OVER (PARTITION BY MANUFACTURERID,MANUFACTURERPART,DECODE(usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New')
                    ORDER BY length(PARTDESCRIPTION) desc )  r
  FROM dist_product ) where r=1 ;

create index na_in_title on  product_master_prod(MANUFACTURERID,MANUFACTURERPART,USAGEGROUP) ;

create index na_in_title_dis on  part_longdescription(MANUFACTURERID,MANUFACTURERPART,USAGEGROUP) ;

update product_master_prod p set title=( SELECT PARTDESCRIPTION  FROM part_longdescription  where manufacturerid=372 and MANUFACTURERID=p.MANUFACTURERID and MANUFACTURERPART=p.MANUFACTURERPART and
   DECODE(usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New')=DECODE(p.usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New'))
    where  manufacturerid=372 AND NVL(contentproviderid,0)!=1 and exists
   ( SELECT 1  FROM part_longdescription  where manufacturerid=372 and MANUFACTURERID=p.MANUFACTURERID and MANUFACTURERPART=p.MANUFACTURERPART and
   DECODE(usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New')=DECODE(p.usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New'));
COMMIT;

update product_master_prod p set title=( SELECT PARTDESCRIPTION  FROM part_longdescription  where manufacturerid=156 and MANUFACTURERID=p.MANUFACTURERID and MANUFACTURERPART=p.MANUFACTURERPART and
   DECODE(usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New')=DECODE(p.usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New'))
    where  manufacturerid=156 AND NVL(contentproviderid,0)!=1 and exists
   ( SELECT 1  FROM part_longdescription  where manufacturerid=156 and MANUFACTURERID=p.MANUFACTURERID and MANUFACTURERPART=p.MANUFACTURERPART and
   DECODE(usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New')=DECODE(p.usagegroup,'5-REFURBISHED','Refurb','6-REMANUFACTURED','Remanufactured','New'));
COMMIT;   
DROP INDEX na_in_title;
   
UPDATE product_master_prod SET  title = SUBSTR(title,3,LENGTH(title))
WHERE   manufacturerid not in(372,11341,6323) AND UPPER(title) LIKE ('HP%');
COMMIT;

UPDATE product_master_prod SET  description = SUBSTR(description,3,LENGTH(description))
WHERE   manufacturerid not in(372,11341,6323) AND UPPER(description) LIKE ('HP%');
COMMIT;

UPDATE product_master_prod SET  title = SUBSTR(title,1,INSTR(UPPER(title),'EQUIVALENT TO HP')-1)
||'Replacement for HP'||substr(title,INSTR(UPPER(title),'EQUIVALENT TO HP')+16,LENGTH(title))
WHERE  manufacturerid not in(372,11341,6323) AND  UPPER(title) LIKE ('%EQUIVALENT TO HP%');
COMMIT;

update product_master_prod set title= SUBSTR(TRIM(REPLACE(REPLACE(REPLACE(REPLACE(' '||title||' ',' HP ',' Replacement for HP '),' Hp ',' Replacement for HP ') ,' hp ',' Replacement for HP '),',HP ',' Replacement for HP ')),1,999)
where manufacturerid not in(372,11341,6323) and ' '||lower(title)||' ' like '% hp %'
and lower(title) not like '%replacement%' and lower(title) not like '%alternative%';
COMMIT;

update product_master_prod set title= SUBSTR(TRIM(REPLACE(REPLACE(REPLACE(REPLACE(' '||title||' ',' HP ',' Replacement for HP '),' Hp ',' Replacement for HP ') ,' hp ',' Replacement for HP '),',HP ',' Replacement for HP ')),1,999)
where manufacturerid not in(372,11341,6323) and ' '||lower(title)||' ' like '%,hp %'
and lower(title) not like '%replacement%' and lower(title) not like '%alternative%';
COMMIT;

update product_master_prod set title= SUBSTR(TRIM(REPLACE(REPLACE(REPLACE(REPLACE(' '||title||' ',',hP,',' Replacement for HP '),',Hp,',' Replacement for HP ') ,',hp,',' Replacement for HP '),',HP,',' Replacement for HP ')),1,999)
where manufacturerid not in(372,11341,6323) and ' '||lower(title)||' ' like '%,hp,%'
and lower(title) not like '%replacement%' and lower(title) not like '%alternative%';
COMMIT;

UPDATE product_master_prod SET description='' where manufacturerid not in(372,11341,6323) and lower(' '||description||' ') like '% hp %' ;
COMMIT;

update product_master_prod set title=REPLACE( title,'AOA','Acer Aspire ONE ')
where manufacturerid=15 and title like 'AOA%';
commit;

UPDATE product_master_prod SET  title = SUBSTR(title,3,LENGTH(title))
WHERE   manufacturerid not in(372,11341,6323) AND UPPER(title) LIKE ('HP%');
COMMIT;

UPDATE product_master_prod SET  description = SUBSTR(description,3,LENGTH(description))
WHERE   manufacturerid not in(372,11341,6323) AND UPPER(description) LIKE ('HP%');
COMMIT;

UPDATE product_master_prod SET  title = SUBSTR(title,1,INSTR(UPPER(title),'EQUIVALENT TO HP')-1)
||'Replacement for HP'||substr(title,INSTR(UPPER(title),'EQUIVALENT TO HP')+16,LENGTH(title))
WHERE  manufacturerid not in(372,11341,6323) AND  UPPER(title) LIKE ('%EQUIVALENT TO HP%');
COMMIT;

update product_master_prod set title= SUBSTR(TRIM(REPLACE(REPLACE(REPLACE(REPLACE(' '||title||' ',' HP ',' Replacement for HP '),' Hp ',' Replacement for HP ') ,' hp ',' Replacement for HP '),',HP ',' Replacement for HP ')),1,999)
where manufacturerid not in(372,11341,6323) and ' '||lower(title)||' ' like '% hp %'
and lower(title) not like '%replacement%' and lower(title) not like '%alternative%';
COMMIT;

update product_master_prod set title= SUBSTR(TRIM(REPLACE(REPLACE(REPLACE(REPLACE(' '||title||' ',' HP ',' Replacement for HP '),' Hp ',' Replacement for HP ') ,' hp ',' Replacement for HP '),',HP ',' Replacement for HP ')),1,999)
where manufacturerid not in(372,11341,6323) and ' '||lower(title)||' ' like '%,hp %'
and lower(title) not like '%replacement%' and lower(title) not like '%alternative%';
COMMIT;

update product_master_prod set title= SUBSTR(TRIM(REPLACE(REPLACE(REPLACE(REPLACE(' '||title||' ',',hP,',' Replacement for HP '),',Hp,',' Replacement for HP ') ,',hp,',' Replacement for HP '),',HP,',' Replacement for HP ')),1,999)
where manufacturerid not in(372,11341,6323) and ' '||lower(title)||' ' like '%,hp,%'
and lower(title) not like '%replacement%' and lower(title) not like '%alternative%';

update product_master_prod
set title='Honeywell PX65A 6 inch, ethernet printer rewinder',
Description='PX65A ETHERNET REWINDER + LABEL TAKEN SENSE,THERMAL TRANSFER, 203 DPI, US and EU POWER CORD'
where manufacturerpart='PX65A00000010200' and manufacturerid=4491;
commit;

UPDATE product_master_prod SET description='' where manufacturerid not in(372,11341,6323) and lower(' '||description||' ') like '% hp %' ;
COMMIT;

UPDATE product_master_prod p SET description= description||','||(select specvalue FROM etilize_specs e where spechead='Package Contents'
and exists (select 1 from product_master_prod where subcategoryid=4871 and productid=e.productid and contentproviderid=1)
and rownum<2)
WHERE subcategoryid=4871 AND EXISTS (SELECT 1 FROM etilize_specs WHERE spechead='Package Contents' AND productid=p.productid)
AND LENGTH(description)<3900
AND contentproviderid=1;
COMMIT;

update product_master_prod set description='<p>'||description||'</p>' where description is not null and length(description)<3993;
commit;

update product_master_prod set title = replace(title, 'LJ ','Laserjet ')
where title like 'LJ %'
and categoryid = 10153;
COMMIT;
CREATE INDEX pm_prod_mfrpart ON product_master_prod(manufacturerpart,manufacturerid)  nologging tablespace TS_INDX_NEW;
CREATE INDEX pm_prod_catid ON product_master_prod(categoryid,subcategoryid)  nologging tablespace TS_INDX_NEW;

--Exceptional updates--
UPDATE product_master_prod SET title='HP Elitebook 840 G1 i5-4300U 14HD+ 4GB/500GB',thumbnail='6273_J9T65US.jpg',
description='HP Elitebook 840 G1 i5-4300U, W7PRO32 wW8.1Pro LIC CAN/ENG, Integrated 720p HD, 14 LED HD+ SVA AG f/CAM flat, 4GB 1600 DDR3L 1DM, 500GB 7200RPM, 45 Watt, 3C 50 WHr Long Life, I 7260AN abgn 2x2 +BT 4.0 LE WW, 3/3/0 US'
where manufacturerid=372 and manufacturerpart='J9T65US#ABA';

update product_master_prod set title='ZEBRA EVM/EMC, ET60 TABLET, WLAN, 10.1" HEATED DISPLAY, 8GB RAM, 128 GB FLASH, ANDROID GMS, NO BATTERY, NORTH AMERICA'
where manufacturerpart='ET60AW-0HQAGN00A0-NA'; 
commit;


update product_master_prod set thumbnail='thumb_10136341.jpg' where manufacturerpart='286776-B22' and
manufacturerid=372 and thumbnail is null ;

update product_master_prod set title = replace(title,'\n','')
where title is not null and title like '%\n%';
commit;

update product_master_prod set title = replace(title,'\t','')
where title is not null and title like '%\t%';
commit;

update product_master_prod set description = replace(description,'\n','')
where description is not null and description like '%\n%';
commit;

update product_master_prod set description = replace(description,'\t','')
where description is not null and description like '%\t%';
commit;

update product_master_prod set usagegroup = '5-NFR',  usageflag = 'VAR'
	where usageflag='ALL'
and (UPPER(title) like '%DEMO%' OR upper(manufacturerpart) like '%DEMO%' or
upper(manufacturerpart) like '%RATLXDEMO%'   or upper(manufacturerpart) like '%DEMO/%')	;
COMMIT;
update product_master_prod set title=(title||' - For HP LaserJet 2100 and 2200 Series') where manufacturerpart='C4096A';
update product_master_prod set title=(title||' - For HP LaserJet 2300 Series printers') where manufacturerpart='Q2610A';
update product_master_prod set title=(title||' - For HP LaserJet 1012') where manufacturerpart='Q2612A';
update product_master_prod set title=(title||' - For 1200 Series '||'& '||'more…') where manufacturerpart='51645A';
update product_master_prod set title=(title||' - For HP Color LaserJet 2550 series printers') where manufacturerpart='Q3971A';
update product_master_prod set title=(title||' - For HP Color LaserJet 2550 series printers') where manufacturerpart='Q3972A';
update product_master_prod set title=(title||' - For HP Color LaserJet 2550 series printers') where manufacturerpart='Q3973A';
update product_master_prod set title=(title||' - For HP Laserjet 2400 Series') where manufacturerpart='Q6511A';
update product_master_prod set title=(title||' - For 2550') where manufacturerpart='Q3964A';
update product_master_prod set title=(title||' - For 5P/5MP/6P/6MP') where manufacturerpart='Q3903A';
update product_master_prod set title=(title||' - For HP LaserJet 1000; 1200; 1220; 3300; 3380') where manufacturerpart='C7115A';
update product_master_prod set title=(title||' - For HP Laserjet 1160 and 1320') where manufacturerpart='Q5949A';
update product_master_prod set title=(title||' - For 4650 Printer') where manufacturerpart='Q3675A';
update product_master_prod set title=title||' - As compatible with the Color LaserJet 4600/4650' where  manufacturerpart in ('C9720A', 'C9721A', 'C9722A', 'C9723A') and manufacturerid=372;
update product_master_prod set title=(title||' - As compatible with the Printer 2550') where manufacturerpart in ('Q3960A' ,'Q3961A' ,'Q3962A' ,'Q3963A') and manufacturerid=372;
commit;

update product_master_prod set title='HP Image Transfer Kit - Image Transfer Kit - For 4650 Printer and HP4600 printer.'
 where  Manufacturerpart='Q3675A';
 
update product_master_prod
set title='DEMO SURFACE LAPTOP 5 13IN15/16/512 WIN11 BLACK MULTI 1'
where manufacturerpart='R8X-00024' and manufacturerid=538;
commit;

update product_master_prod p set  categoryid=4900,subcategoryid=11114
 where exists (select 1 from dist_product where distributorid=15 and partid=p.partid)
 and upper(title) like '%MICROWAVE%' and categoryid=10052;
COMMIT;

create index  search_string_one on product_master_prod(partid,manufacturerpart);
create index  search_string_two on dist_product (partid,manufacturerpart);

alter table product_master_prod add SEARCHSTRING varchar2(4000);

CREATE TABLE searchstring1 AS
select DISTINCT partid,TRIM(vendorname)  vendorname
FROM dist_product ;

create index  inx_string_pid on searchstring1 (partid);

update product_master_prod pt set SEARCHSTRING=(select listagg(vendorname,' ') within group (order by vendorname)
from searchstring1 where partid=pt.partid);
COMMIT;

DROP TABLE searchstring1;

CREATE TABLE searchstring1 AS
select DISTINCT partid,TRIM(MANUFACTURERPART)  MANUFACTURERPART
FROM dist_product ;

create index  inx_string_pid on searchstring1 (partid);

update product_master_prod pt set SEARCHSTRING=SEARCHSTRING||' '||(select listagg(manufacturerpart,' ') within group (order by manufacturerpart) from
 searchstring1 d where d.partid=pt.partid and d.manufacturerpart<>pt.manufacturerpart)
 where exists (select 1 from dist_product d  where d.partid=pt.partid and d.manufacturerpart<>pt.manufacturerpart);
COMMIT;

DROP TABLE searchstring1;
 
DROP INDEX search_string_one;
DROP INDEX search_string_two;

update product_master_prod set thumbnail='I45691566.jpg' where manufacturerpart='C9V75AA#ABA' and manufacturerid=372;
COMMIT;

update product_master_prod set thumbnail='6370_BarTender_Box.jpg'  where manufacturerid=4686;
COMMIT;

--Category updates--
UPDATE product_master_prod p SET categoryid=5193,subcategoryid=10198
WHERE EXISTS (SELECT 1 FROM dist_product WHERE distributorid in(81,73,74,67,68,65,64,84) AND partid=p.partid);
COMMIT;

UPDATE product_master_prod p SET categoryid=10052,subcategoryid=5160
WHERE EXISTS (SELECT 1 FROM dist_product WHERE distributorid in(110) AND partid=p.partid);
COMMIT;

update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153,10000000) and subcategoryid in (4810, 4805, 4820, 10000001)
and instr(upper(title),'CARTRIDGE') > 0;
COMMIT; 
update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153,10000000) and subcategoryid in (4810,  4805, 4820, 10000001)
and instr(upper(title),'RIBBON') > 0;
COMMIT; 
update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153,10000000) and subcategoryid in (4810, 4805, 4820, 10000001)
and instr(upper(title),'DRUM KIT') > 0;
COMMIT; 
update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153,10000000) and subcategoryid in (4810, 4805, 4820, 10000001)
and instr(upper(title),' INK ') > 0;
COMMIT;
update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153,10000000) and subcategoryid in (4810, 4805, 4820, 10000001)
and instr(upper(title||'~'),' INK~') > 0;
COMMIT; 
update product_master_prod set categoryid = 5193, subcategoryid = 10795
where categoryid in (10061,10000000) and subcategoryid in (4855, 10000001)
and instr(upper(title),'BARCODE LABEL') > 0;
 
update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153) and subcategoryid in (4810)
and instr(upper(title),'CART') > 0;
COMMIT;

update product_master_prod set categoryid = 5193, subcategoryid = 10198
where categoryid in (10153, 10000000) and subcategoryid in (4810, 10000001)
and instr(upper(title),'TONER') > 0;

update product_master_prod set categoryid = 10082, subcategoryid = 10201
where manufacturerpart in ('ASLCD7V', 'ASLCD7V-BK', 'VE170M', 'VG150M');

update product_master_prod set categoryid=10052, subcategoryid=5160
where manufacturerid=32 and categoryid=10000000 and subcategoryid=10000001;
commit;

update product_master_prod set categoryid=10052 , subcategoryid=5160 where manufacturerpart like 'CSACS%' ;
update product_master_prod set categoryid=10052 , subcategoryid=5160 where  manufacturerpart like 'S4K%' AND MANUFACTURERID=156 AND title LIKE '%Firmware%' ;
COMMIT;
update product_master_prod set categoryid=10052 , subcategoryid=10116 where manufacturerpart like 'S4K%' AND MANUFACTURERID=156
and (title LIKE '%IOS ENHANCED%' or title LIKE '%IOS ENHNCD%') ;
update product_master_prod set categoryid=10052 , subcategoryid=10114 where manufacturerid = 32 ;
commit;


UPDATE product_master_prod e SET categoryid=10000000,subcategoryid=10000001
WHERE (categoryid IS NULL OR subcategoryid IS NULL);
COMMIT;

update product_master_prod set categoryid =  4900,subcategoryid = 10509 where (title like upper('%NOTE,DISPENSR%') or title like '%NOTE,DISPENSR%') and categoryid = 10000000;
update product_master_prod set categoryid =  4900,subcategoryid = 10347 where (title like upper('%WIPES%') or title like '%WIPES%') and categoryid = 10000000;
COMMIT;

update product_master_prod set categoryid =5193 ,subcategoryid =10198
where upper(title) like '%FILM REFILL%' 
and categoryid = 10000000;

update product_master_prod set categoryid =10039 ,subcategoryid =4962
where upper(title) like '%ENERGIZER%BATTERIE%' 
and categoryid = 10000000;

update product_master_prod set categoryid =10061 ,subcategoryid =5116
where (upper(title) like '% TAPE %' or upper(title) like '% TAPE')
and categoryid = 10000000;
COMMIT;

update product_master_prod set categoryid =4900 ,subcategoryid =10473
where upper(title) like '% BAGS' and categoryid = 10000000;

update product_master_prod set categoryid =10011 ,subcategoryid =10000
where upper(title) like '%WARRANTY' and categoryid = 10000000;
COMMIT;
update product_master_prod set categoryid =10011 ,subcategoryid =10000
where  upper(title) like '%APPLE CARE%' and categoryid = 10000000 and manufacturerid=67;
COMMIT;

update product_master_prod set categoryid =10052 ,subcategoryid =5160
where upper(title) like '%SOFTWARE' and categoryid = 10000000;

update product_master_prod set categoryid =4900 ,subcategoryid =11040
where upper(title) like '% PRINTWHEEL%' and categoryid = 10000000;
COMMIT;
update product_master_prod set categoryid =4900 ,subcategoryid =5131
where (upper(title) like '%BRIEFCASE%' or upper(title) like '% PW%') and categoryid = 10000000;

update product_master_prod set categoryid =5193 ,subcategoryid =10544 where upper(title) like '%BADGES'  and categoryid = 10000000;

update product_master_prod set categoryid =4900 ,subcategoryid =10565 where upper(title) like '%SHRED%OIL%'  and categoryid = 10000000;
COMMIT;

UPDATE product_master_prod  SET categoryid =10052, subcategoryid =10007
where (title like '%VMWARE%VSPHERE%' OR title like '%VMWARE%CLOUD%')  AND manufacturerid=3856
AND categoryid =10011 AND subcategoryid =10000  AND TITLE NOT LIKE '%SERVICE%';
COMMIT;

UPDATE product_master_prod  SET categoryid =10052, subcategoryid =10007
where  MANUFACTURERPART= '24281-M0014' AND manufacturerid=11279
AND categoryid =10061 AND subcategoryid =10468;
COMMIT;
 
update product_master_prod set categoryid = 4900,subcategoryid =10708 where upper(manufacturername) like '%BRETFORD%' and categoryid=10000000 and categoryid=10000000;

UPDATE product_master_prod set subcategoryid=10374
where upper(TITLE) like '%BLADE%SERVER%' and categoryid=10041 and subcategoryid not in (10374) 
and manufacturerid not in (156);
COMMIT;

UPDATE product_master_prod e SET categoryname=(SELECT groupdescription FROM partgroup WHERE partgroup=categoryid)
,subcategoryname=(SELECT categorydescription FROM partcategory WHERE partcategory=subcategoryid);
COMMIT;


DECLARE
CURSOR get_partcat IS
SELECT * from partcategory WHERE shipweight IS NOT NULL AND IMAGEFILENAME<>'DEFAULT' AND partgroup NOT IN(10011,10052);

BEGIN
	
	BEGIN
		EXECUTE IMMEDIATE 'create index prtshipwt on PRODUCT_MASTER_PROD(categoryid,subcategoryid) nologging tablespace TS_INDX_NEW';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check prtshipwt indx	'|| SQLERRM);
	END;
	
	FOR i IN get_partcat LOOP
		
		update PRODUCT_MASTER_PROD set weight=i.shipweight
		where categoryid=i.partgroup
		and subcategoryid=i.partcategory
		AND NVL(weight,0)<0.02 ;
		
	END LOOP;
	
	COMMIT;

	BEGIN
		EXECUTE IMMEDIATE 'drop index prtshipwt';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check prtshipwt indx	'|| SQLERRM);
	END;
	
	UPDATE vs_partcategory_org pc
	SET IMAGEFILENAME=(SELECT IMAGEFILENAME FROM  partcategory  WHERE partcategory=pc.partcategory)
	, SHIPWEIGHT=(SELECT SHIPWEIGHT FROM  partcategory  WHERE partcategory=pc.partcategory)
	WHERE  partcategory>1000;
	COMMIT;
	
END;
/

update PRODUCT_MASTER_PROD set WEIGHT=0
where subcategoryid in (10114,10012,10000,11071,5160,10007)
AND ' '||upper(title)||' ' NOT like '% CD %'
AND ' '||upper(title)||' ' NOT like '% DVD %'
AND ' '||upper(title)||' ' NOT like '% CD/DVD %'
AND ' '||upper(title)||' ' NOT like '% DISC %'
AND ' '||upper(title)||' ' NOT like '% KIT %'
AND ' '||upper(title)||' ' NOT like '% MEDIA %'
AND  NVL(WEIGHT,0)<0.2;
COMMIT;

update PRODUCT_MASTER_PROD set WEIGHT=4.8 where manufacturerpart='05510' and MANUFACTURERID=3892;
update PRODUCT_MASTER_PROD set WEIGHT=4.1 where manufacturerpart='81MB001DUS' and manufacturerid=4137;
update PRODUCT_MASTER_PROD set WEIGHT=7.5 where manufacturerpart='PA03770-B615';
update PRODUCT_MASTER_PROD set WEIGHT=0 where manufacturerpart in('LIC-MS220-24-10YR','LIC-MX60-ENT-7YR') and MANUFACTURERID=156;
COMMIT;
CREATE INDEX pm_prd_mfrpart ON PRODUCT_MASTER_PROD(substr(manufacturerpart,1,instr(manufacturerpart,'#')-1));

UPDATE product_master_prod p SET thumbnail=(select IMAGE_NAME from product_content
where manufacturerpart=substr(p.manufacturerpart,1,instr(p.manufacturerpart,'#')-1) and provider_id=372 and manufacturerid IN(372,11341)
and IMAGE_NAME IS NOT NULL AND rownum<2)
WHERE EXISTS (select 1 from product_content where manufacturerpart=substr(p.manufacturerpart,1,instr(p.manufacturerpart,'#')-1)
and provider_id=372 and manufacturerid IN (372,11341) and IMAGE_NAME IS NOT NULL)
AND manufacturerid IN(372,11341)
AND thumbnail IS NULL;
COMMIT;

UPDATE product_master_prod t1
SET t1.thumbnail = (
    SELECT distinct t2.image_name
    FROM product_content t2
    WHERE t1.manufacturerpart = t2.manufacturerpart
      AND t1.manufacturerid = 4464
      AND t2.manufacturerid = 885
      AND t2.image_name IS NOT NULL
and provider_id=-10
)
WHERE t1.manufacturerid = 4464
  AND t1.thumbnail IS NULL
  AND EXISTS (
      SELECT 1
      FROM product_content t2
      WHERE t1.manufacturerpart = t2.manufacturerpart
        AND t2.manufacturerid = 885 and provider_id=-10
        AND t2.image_name IS NOT NULL);
commit; 

update manufacturer set manufacturername=trim(manufacturername);
commit;

Execute DBMS_STATS.GATHER_TABLE_STATS (ownname => 'VSCATALOG' , tabname =>'PRODUCT_MASTER_PROD' ,cascade => true);  
Execute DBMS_STATS.GATHER_TABLE_STATS (ownname => 'VSCATALOG' , tabname =>'DIST_PRODUCT' ,cascade => true);  

set timing off;
select sysdate "Ended at" from dual;
EXIT;
