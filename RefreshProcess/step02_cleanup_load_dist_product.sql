DROP TABLE vscatalogarch.dist_product_bkp;
CREATE TABLE vscatalogarch.dist_product_bkp AS SELECT * FROM dist_product;

alter session set sort_area_size=6400000;

DROP TABLE vscatalogarch.product_master_bkp;
CREATE TABLE vscatalogarch.product_master_bkp AS SELECT * FROM product_master;

INSERT INTO vscatalogarch.product_master_arch SELECT * FROM product_master WHERE isactive<>1 AND trunc(LASTMODIFIEDON)<trunc(sysdate-180);
DELETE FROM product_master WHERE isactive<>1 AND trunc(LASTMODIFIEDON)<trunc(sysdate-180);

DELETE  FROM distpart_staging WHERE ROWID  NOT IN(
SELECT MAX(ROWID) FROM  distpart_staging GROUP BY distributorid,distributorsku);
COMMIT;

DELETE FROM distpart_staging WHERE LENGTH(MANUFACTURERPART)>100;
COMMIT;

truncate table distpart_staging_del;

-- insert into distpart_staging_del
-- select * from distpart_staging WHERE distributorid=15 and distcategorycode in
-- (548589000,548590000,548591000,548592000,548593000,548594000,548595000,
-- 548596000,548597000,548598000,548599000,548600000,548601000,548602000); 

-- DELETE from distpart_staging WHERE distributorid=15 and
-- distcategorycode in(548589000,548590000,548591000,548592000,548593000,548594000,548595000,
-- 548596000,548597000,548598000,548599000,548600000,548601000,548602000);
-- COMMIT;

INSERT INTO distpart_staging_del
SELECT * FROM distpart_staging WHERE distributorid = 15 AND distcategorycode IN 
('054810371030', '054805990000','054805980000','054805960000', '054805890000', '054806010000', '054806020000', '054805900000','054807430000','054805950000','054805910000',
 '054805970000','054805920000', '054806000000','054805930000','054805940000');


DELETE from distpart_staging WHERE distributorid=15 and
 distcategorycode in('054810371030', '054805990000','054805980000','054805960000', '054805890000', '054806010000', '054806020000', '054805900000','054807430000','054805950000','054805910000',
 '054805970000','054805920000', '054806000000','054805930000','054805940000');
COMMIT;

insert into distpart_staging_del
select * from distpart_staging WHERE distributorid=51 and distcategorycode in
(548589000,548590000,548591000,548592000,548593000,548594000,548595000,
548596000,548597000,548598000,548599000,548600000,548601000,548602000);

DELETE from distpart_staging WHERE distributorid=51 and
distcategorycode in(548589000,548590000,548591000,548592000,548593000,548594000,548595000,
548596000,548597000,548598000,548599000,548600000,548601000,548602000);
COMMIT;

update distpart_staging set ManufacturerName=ManufacturerName||' ACADEMIC' where DISTRIBUTORID=2 and (UPPER(PartDescription1) like '% ACAD %'
OR UPPER(PartDescription1) like '% ACADEMIC %' OR UPPER(PartDescription1) like '%GOVT/ACAD %'
OR UPPER(PartDescription1) like '%SELF STUDY%' OR UPPER(PartDescription1) like '%ACAD %'
OR UPPER(PartDescription1) like '%- Training%')
AND (ManufacturerName not like '%ACAD%' and ManufacturerName not like '%EDUC%');

update distpart_staging set ManufacturerName=ManufacturerName||' ACADEMIC'
where DISTRIBUTORID=2 and (UPPER(PartDescription1) like '% EDU %' OR UPPER(PartDescription1) like '% EDUCATION %'
OR UPPER(PartDescription1) like '%/EDU %') AND (ManufacturerName not like '%EDUC%' AND ManufacturerName not like '%ACAD%');

update distpart_staging set ManufacturerName=ManufacturerName||' ACADEMIC' where DISTRIBUTORID=21 and (UPPER(PartDescription1) like '% ACAD %'
OR UPPER(PartDescription1) like '% ACADEMIC %' OR UPPER(PartDescription1) like '%GOVT/ACAD %'
OR UPPER(PartDescription1) like '%SELF STUDY%' OR UPPER(PartDescription1) like '%ACAD %'
OR UPPER(PartDescription1) like '%- Training%')
AND (ManufacturerName not like '%ACAD%' and ManufacturerName not like '%EDUC%');

update distpart_staging set ManufacturerName=ManufacturerName||' ACADEMIC'
where  DISTRIBUTORID=21 and (UPPER(PartDescription1) like '% EDU %' OR UPPER(PartDescription1) like '% EDUCATION %'
OR UPPER(PartDescription1) like '%/EDU %') AND (ManufacturerName not like '%EDUC%' AND ManufacturerName not like '%ACAD%');

UPDATE distpart_staging set manufacturername=manufacturername||' ACADEMIC' where DISTRIBUTORID=15 and
(upper(PARTTITLE) like '% EDU %' or upper(PARTTITLE) like '% EDUCATION %' or upper(PARTTITLE) like '%/EDU %' or upper(PARTTITLE) like  '% ACAD %' or  upper(PARTTITLE) like '% ACADEMIC %' or upper(PARTTITLE) like '%GOVT/ACAD %' or  upper(PARTTITLE) like '%- ACADEMIC%')
and upper(manufacturername) not like '%ACAD%';

UPDATE distpart_staging set manufacturername=manufacturername||' ACADEMIC' where DISTRIBUTORID=51 and
(upper(PARTTITLE) like '% EDU %' or upper(PARTTITLE) like '% EDUCATION %' or upper(PARTTITLE) like '%/EDU %' or upper(PARTTITLE) like  '% ACAD %' or  upper(PARTTITLE) like '% ACADEMIC %' or upper(PARTTITLE) like '%GOVT/ACAD %' or  upper(PARTTITLE) like '%- ACADEMIC%')
and upper(manufacturername) not like '%ACAD%';
COMMIT;

UPDATE distpart_staging set MANUFACTURERNAME=manufacturername||' ACADEMIC' 
where (upper(PARTDESCRIPTION1) like '% EDU %' or upper(PARTDESCRIPTION1) like '% EDUCATION %' or upper(PARTDESCRIPTION1) like '%/EDU %' or upper(PARTDESCRIPTION1) like  '% ACAD %' or  upper(PARTDESCRIPTION1) like '% ACADEMIC %' or upper(PARTDESCRIPTION1) like '%GOVT/ACAD %' or upper(PARTDESCRIPTION1) like '%SELF STUDY%' or upper(PARTDESCRIPTION1) like '%- Training%')
and upper(manufacturername) not like '%ACAD%'
AND distributorid=16;

update distpart_staging set manufacturername=manufacturername||' ACADEMIC'
where (upper(parttitle) like '% EDU %' or upper(parttitle) like '% EDUCATION %' or upper(parttitle) like '%/EDU %' or upper(parttitle) like  '% ACAD %' or  upper(parttitle) like '% ACADEMIC %' or upper(parttitle) like '%GOVT/ACAD %' or upper(parttitle) like '%SELF STUDY%' or upper(parttitle) like '%- Training%') and upper(manufacturername) not like '%ACAD%' and distributorid=20;

update distpart_staging a set MANUFACTURERNAME=(select mfg_name  from sp_mfr  where mfg_cd=substr(a.DISTRIBUTORSKU,1,3))
where distributorid in(89,66);
commit;

UPDATE distpart_staging SET manufacturername='NATIONAL INDUSTRIES FOR THE BLIND'
where (upper(PARTTITLE) LIKE '%SKILCRAFT%' OR UPPER(PARTDESCRIPTION1) LIKE '%SKILCRAFT%');
commit;

update distpart_staging set partweight=0 where distributorid=94 and partweight>600;
COMMIT;

UPDATE distpart_staging SET
	partweight  = NVL(partweight,0)/100
	,partlength = NVL(partlength,0)/100
	,partwidth  = NVL(partwidth,0)/100
	,partheight = NVL(partheight,0)/100
	,shipweight = NVL(shipweight,0)/100
	,shiplength = NVL(shiplength,0)/100
	,shipwidth  = NVL(shipwidth,0)/100
	,shipheight = NVL(shipheight,0)/100
	WHERE distributorid=89;
COMMIT;


UPDATE distpart_staging SET upc=''  WHERE LENGTH(UPC)>20;
COMMIT;

UPDATE distpart_staging SET manufacturerpart=REPLACE(manufacturerpart,'"','') WHERE  manufacturerpart LIKE '"%"';
COMMIT;

UPDATE distpart_staging SET manufacturerpart=TRIM(UPPER(manufacturerpart)),distributorsku=TRIM(distributorsku),manufacturername=TRIM(manufacturername) ;
COMMIT;


UPDATE distpart_staging i SET (GROUPNAME,CATEGORYNAME)=(SELECT CASE WHEN distributorid=89 THEN 'SPR' ELSE groupname END,categoryname FROM Category_staging
				WHERE groupid= i.PARTGROUP AND CATEGORYID= i.PARTCATEGORY AND distid=i.distributorid AND ROWNUM<2)
WHERE EXISTS (SELECT 1 FROM Category_staging WHERE groupid= i.PARTGROUP AND CATEGORYID= i.PARTCATEGORY  AND distid=i.distributorid) 
AND distributorid IN(87,78,89);				
COMMIT;

UPDATE distpart_staging i SET (GROUPNAME,CATEGORYNAME)=(SELECT GRPNAME,CATNAME FROM dh_catsub_new
				WHERE cat=i.partsubcategory AND ROWNUM<2)
WHERE EXISTS (SELECT 1 FROM dh_catsub_new WHERE  cat=i.partsubcategory) 
AND distributorid IN(16,61);				
COMMIT;

UPDATE distpart_staging i SET (GROUPNAME,CATEGORYNAME)=(SELECT CATEGORYNAME,  FILLER2 FROM Category_staging
				WHERE groupid||categoryid=i.DISTCATEGORYCODE and filler1=i.partgroup AND distid=i.distributorid AND ROWNUM<2)
WHERE EXISTS (SELECT 1 FROM Category_staging WHERE groupid||categoryid=i.DISTCATEGORYCODE and filler1=i.partgroup AND distid=i.distributorid)
AND distributorid IN(2,21);
COMMIT;

UPDATE distpart_staging i SET (GROUPNAME,CATEGORYNAME)=(SELECT groupname,categoryname FROM Category_staging
				WHERE FILLER1=i.DISTCATEGORYCODE AND distid=i.distributorid AND ROWNUM<2)
WHERE EXISTS (SELECT 1 FROM Category_staging WHERE  FILLER1=i.DISTCATEGORYCODE AND distid=i.distributorid) 
AND distributorid IN(113);				
COMMIT;


UPDATE distpart_staging SET categoryname=groupname WHERE categoryname IS NULL;
COMMIT;

INSERT INTO cat_map_staging
(DISTID,DISTCD,RECSRL,DISTGRPNAME,DISTCATNAME)
select distinct e.distributorid,d.distributorshortname,9999,substr(e.GROUPNAME,1,100),substr(e.CATEGORYNAME,1,100)
from distpart_staging e, distributor d
where d.distributorid=e.distributorid and GROUPNAME is not null  AND CATEGORYNAME IS NOT NULL  
AND NOT EXISTS (SELECT 1 FROM cat_map_staging
                WHERE DISTID=e.distributorid AND UPPER(DISTGRPNAME)=UPPER(substr(e.GROUPNAME,1,100)) AND UPPER(DISTCATNAME)=UPPER(substr(e.CATEGORYNAME,1,100)));


-- This is special issue due to IM, manufacturerpart in ('CE401A','CE402A'), vendorname given is HPE Sourcing while it should be HP Inc.
update distpart_staging set manufacturername='HP Inc.' where manufacturerpart in ('CE401A','CE402A') and distributorid=2 
and manufacturername ='HPE SOURCING';
COMMIT;

TRUNCATE TABLE dist_product;

EXECUTE vs_eu_drop_indexs('dist_product');

INSERT INTO dist_product (DISTRIBUTORID,MANUFACTURERID,MANUFACTURERPART,MANUFACTURERSKU,SKU,MSRP,vendorname,USAGEGROUP,USAGEFLAG,partdescription)
SELECT distributorid,'',UPPER(manufacturerpart)
,REPLACE(TRANSLATE(manufacturerpart,'-_?/\!@#$%^&*()|:,;<>"~`''','*'),'*','')
,distributorsku,msrp,SUBSTR(manufacturername,1,99),'0-REGULAR','ALL'
,SUBSTR((CASE WHEN distributorid in (2,21) THEN PartDescription1||' '||PartDescription2 ELSE  parttitle END),1,990) parttitle
FROM distpart_staging e WHERE nvl(active,'Y')='Y' ;

CREATE INDEX dp_didsku ON dist_product(distributorid,sku)  nologging tablespace TS_INDX_NEW;
CREATE INDEX dp_mfridsku ON dist_product(manufacturerid,manufacturersku)  nologging tablespace TS_INDX_NEW;

update dist_product set manufacturerpart=replace(manufacturerpart,'"','') where  manufacturerpart like '"%"';
COMMIT;

--UPDATE dist_product SET manufacturerid=6926 where distributorid=84;
--COMMIT;

CREATE INDEX dp_temp ON dist_product(distributorid,vendorname,sku)  nologging tablespace TS_INDX_NEW;
CREATE INDEX dps_temp ON distpart_staging(distributorid,MANUFACTURERNAME,distributorsku)  nologging tablespace TS_INDX_NEW;

update dist_product d set vendorname=(select filler8 from distpart_staging where distributorid in (51,15) 
and MANUFACTURERNAME IN('MISCELLANEOUS AIDC VENDORS','WEIRDWARE VENDOR GROUP','MISC US')
	and distributorsku=d.sku)
	where distributorid in (51,15) and exists
	(select filler8 from distpart_staging where distributorid in (51,15) 
	and MANUFACTURERNAME IN('MISCELLANEOUS AIDC VENDORS','WEIRDWARE VENDOR GROUP','MISC US')
	and distributorsku=d.sku)
	and vendorname IN('MISCELLANEOUS AIDC VENDORS','WEIRDWARE VENDOR GROUP','MISC US');
COMMIT;	

DROP INDEX dp_temp;
CREATE INDEX dp_temp ON dist_product(LOWER(vendorname)) nologging tablespace TS_INDX_NEW;

update manufactureralias set manufacturerid=11341,MANUFACTURERALIAS='HPE' where manufacturerid=372 and lower(vendorname) like 'hpe%';
update manufactureralias set manufacturerid=11341,MANUFACTURERALIAS='HPE' where manufacturerid=372 and lower(vendorname) like '%enterpris%';
COMMIT;	

EXEC vs_update_mfrid;
EXEC vs_update_mfrid;
EXEC vs_update_mfrid;
commit;

-- EXEC vs_update_mfrid;
-- EXEC vs_update_mfrid;
-- EXEC vs_update_mfrid;
-- commit;

-- EXEC vs_update_mfrid;
-- EXEC vs_update_mfrid;
-- EXEC vs_update_mfrid;
-- commit;

-- EXEC vs_update_mfrid;
-- EXEC vs_update_mfrid;
-- EXEC vs_update_mfrid;
-- commit;

update dist_product set manufacturersku=replace(translate(manufacturerpart,' _?/\!@#$%^&*()|:,;<>"~`''','*'),'*','') WHERE NVL(manufacturerid,0)=4180;
COMMIT;

-- exception for mfr mapping
update dist_product set manufacturerid=378 where
1=1 and vendorname='PCW' AND MANUFACTURERID IS NULL
AND  PARTDESCRIPTION like 'IBM%';
commit;

update dist_product set manufacturerid=372 where
1=1 and vendorname='PCW' AND MANUFACTURERID IS NULL
AND  PARTDESCRIPTION like 'HP%';
commit;

update dist_product set manufacturerid=4137 where
1=1 and vendorname='PCW' AND MANUFACTURERID IS NULL
AND  (PARTDESCRIPTION like '%LEN%' OR lower(PARTDESCRIPTION) like '%thinkpad%');
commit;

update dist_product set manufacturerid=596 where
DISTRIBUTORID IN(1,11) and vendorname='RETAIL BOX PRODUCT' AND MANUFACTURERID IS NULL
AND  PARTDESCRIPTION like 'MCAFEE%';
commit;

update dist_product set manufacturerid=372 where vendorname like 'RETAIL PC - B REMAN' 
AND (partdescription LIKE '%-HP %' or partdescription LIKE '%- HP %' or partdescription LIKE '% COMPAQ %'
or partdescription LIKE '% GATEWAY %') and manufacturerid is null;   

update dist_product set manufacturerid=875 where vendorname like 'RETAIL PC - B REMAN' 
AND (partdescription LIKE '% TOSHIBA %' or partdescription LIKE '% SATELLITE %') and manufacturerid is null;

update dist_product set manufacturerid=1109 where vendorname like 'RETAIL PC - B REMAN' 
AND( partdescription LIKE '% DELL %' or partdescription LIKE '%-DELL %') and manufacturerid is null;

update dist_product set manufacturerid=762 where vendorname like 'RETAIL PC - B REMAN' 
AND (partdescription LIKE '% SAMSUNG %' or partdescription LIKE '%-SAMSUNG %') and manufacturerid is null;

update dist_product set manufacturerid=81 where vendorname like 'RETAIL PC - B REMAN' 
AND (partdescription LIKE '% ASUS %' or partdescription LIKE '%-ASUS %') and manufacturerid is null;

update dist_product set manufacturerid=67 where vendorname like 'RETAIL PC - B REMAN' 
AND (partdescription LIKE '%-MACBOOK %' or partdescription LIKE '% APPLE %') and manufacturerid is null;

update dist_product set manufacturerid=810 where vendorname like 'RETAIL PC - B REMAN' 
AND (partdescription LIKE '%-SONY %' or partdescription LIKE '% VAIO %') and manufacturerid is null;

update dist_product set  manufacturerid=81 where distributorid=51 and vendorname='SUPERCOM REDTAG'
and (upper(partdescription)  like '%ASUS%' or manufacturerPART  LIKE '%ASU%' or manufacturerPART  LIKE 'ME%'
or  manufacturerPART  LIKE 'ET%' or manufacturerPART  LIKE 'X%' or manufacturerPART  LIKE 'EB%')
and manufacturerid is null;

update dist_product set  manufacturerid=378 where distributorid=51 and vendorname='GCE-SERVER PARTS SPECIALIST'
and upper(' '||PARTDESCRIPTION||' ') like '% IBM %';

delete from dist_product where manufacturerpart is null;
delete from dist_product where manufacturerid is null and vendorname is null;

-- -- Added 22/6/23  mapping Strategic Sourcing 
update dist_product set manufacturerid=GET_MANUFACTURER(upper(REPLACE(vendorname,'STRATEGIC SOURCING-','')||'%'))
where upper(vendorname) like 'STRATEGIC SOURCING%';
commit;

EXEC vs_update_mfrid;

update dist_product set manufacturerid=5320 where upper(vendorname) like 'STRATEGIC SOURCING%' AND manufacturerid=-1;
commit;

update dist_product set manufacturerid=10807  where manufacturerid=96 and distributorid=16;

UPDATE dist_product d SET manufacturerid=6329,vendorname = 'NATIONAL INDUSTRIES FOR THE BLIND'
where manufacturerid=6666 and exists (select 1 from dist_product a where a.manufacturerid=6329 and a.MANUFACTURERPART=d.MANUFACTURERPART);
commit;

update dist_product set PARTDESCRIPTION=concat('Ecotek ',PARTDESCRIPTION)
where distributorid=82 and upper(vendorname) like 'ECOTEK' ;
commit;

----EXCEPTIONAL SPECIAL CASE
UPDATE DIST_PRODUCT SET MANUFACTURERID= 99999
WHERE VENDORNAME = 'inhouse-products'
AND DISTRIBUTORID = 110  ;  
commit;

UPDATE DIST_PRODUCT d
SET d.MANUFACTURERID =
    (SELECT m.MANUFACTURERID
       FROM MANUFACTURERALIAS m
      WHERE m.VENDORNAME = REGEXP_SUBSTR(d.PARTDESCRIPTION, '^\S+') AND m.MANUFACTURERID is not null
        AND ROWNUM < 2)
WHERE d.VENDORNAME = 'inhouse-products'
  AND d.DISTRIBUTORID = 110
  AND EXISTS (
        SELECT 1
          FROM MANUFACTURERALIAS m
         WHERE m.VENDORNAME = REGEXP_SUBSTR(d.PARTDESCRIPTION, '^\S+') AND m.MANUFACTURERID is not null);
COMMIT;

UPDATE DIST_PRODUCT SET MANUFACTURERID= 156
WHERE VENDORNAME = 'inhouse-products'
AND DISTRIBUTORID = 110 AND MANUFACTURERID=99999 AND ( UPPER(PARTDESCRIPTION)  LIKE '%CISCO%' or UPPER(PARTDESCRIPTION)  LIKE '%MERAKI%'  or
UPPER(PARTDESCRIPTION)  LIKE '%ON-PREMISES%' or UPPER(PARTDESCRIPTION)  LIKE '%SEC EA%'  AND  UPPER(PARTDESCRIPTION)  LIKE 'IOT%'
or  UPPER(PARTDESCRIPTION)  LIKE 'CLOUD MANAGEMENT%') ;
COMMIT;

UPDATE DIST_PRODUCT SET MANUFACTURERID= 538
WHERE VENDORNAME = 'inhouse-products'
AND DISTRIBUTORID = 110 AND MANUFACTURERID=99999 AND (UPPER(PARTDESCRIPTION)  LIKE '% 365 %' OR UPPER(PARTDESCRIPTION)  LIKE 'WINDOWS SERVER%' OR
UPPER(PARTDESCRIPTION)  LIKE 'WIN SERVER%'  OR
UPPER(PARTDESCRIPTION)  LIKE '%SHAREPOINT%' OR UPPER(PARTDESCRIPTION)  LIKE 'OFFICE%' or UPPER(PARTDESCRIPTION)  LIKE '%POWERPOINT%'
OR UPPER(PARTDESCRIPTION)  LIKE 'SKYPE%' OR UPPER(PARTDESCRIPTION)  LIKE '%EXCHANGE SERVER%' OR UPPER(PARTDESCRIPTION)  LIKE '%BIZTALK SERVER%' OR
UPPER(PARTDESCRIPTION)  LIKE '%PROJECT SERVER%' OR UPPER(PARTDESCRIPTION)  LIKE '%SQL %' OR
UPPER(PARTDESCRIPTION)  LIKE '%EXCEL%' OR UPPER(PARTDESCRIPTION)  LIKE 'WORD%' OR UPPER(PARTDESCRIPTION)  LIKE 'OUTLOOK%')
AND  UPPER(PARTDESCRIPTION)  NOT LIKE 'AVEPOINT%' ; 
COMMIT;

UPDATE DIST_PRODUCT SET MANUFACTURERID= 10702
WHERE VENDORNAME = 'inhouse-products' AND DISTRIBUTORID = 110 AND MANUFACTURERID=99999    AND UPPER(PARTDESCRIPTION)  LIKE 'AVEPOINT%' ; 
COMMIT;

UPDATE DIST_PRODUCT SET MANUFACTURERID= 32
WHERE VENDORNAME = 'inhouse-products' AND DISTRIBUTORID = 110 AND MANUFACTURERID=99999
AND (UPPER(PARTDESCRIPTION)  LIKE '%ADOBE%' OR UPPER(PARTDESCRIPTION)  LIKE '%ACROBAT%') ; 
COMMIT;

UPDATE DIST_PRODUCT SET MANUFACTURERID= 156
WHERE VENDORNAME = 'inhouse-products' AND DISTRIBUTORID = 110 AND MANUFACTURERID=99999
AND (UPPER(PARTDESCRIPTION)  LIKE '%WEBEX%' OR UPPER(PARTDESCRIPTION)  LIKE 'APPDYNAMIC%' OR UPPER(PARTDESCRIPTION)  LIKE 'APPD%'); 
COMMIT;

DROP INDEX dp_temp;
DROP INDEX dps_temp;

-- UPDATE dist_product d SET manufacturerid=11341 where manufacturerid=372
-- and exists (select 1 from dist_product a where a.manufacturerid=11341 and a.MANUFACTURERSKU=d.MANUFACTURERSKU);
-- COMMIT;

select count(1) from dist_product;

select a.DISTRIBUTORID, b.distributorname, count(sku)
from dist_product a, distributor b
where b.distributorid = a.distributorid
GROUP BY a.DISTRIBUTORID, b.distributorname;

EXIT;
