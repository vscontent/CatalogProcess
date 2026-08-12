
execute UPDTMFR_IMG;
execute UPD_PART_IMG;

UPDATE product_master_prod a
SET a.thumbnail = (
    SELECT b.logofilename
    FROM manufacturer b
    WHERE 
     a.MANUFACTURERID=b.MANUFACTURERID
    and a.MANUFACTURERNAME=b.MANUFACTURERNAME
    AND b.logofilename IS NOT NULL)
where EXISTS (SELECT 1
      FROM manufacturer b
	  where a.MANUFACTURERID=b.MANUFACTURERID
      and a.MANUFACTURERNAME=b.MANUFACTURERNAME
	  AND b.logofilename IS NOT NULL)
	  AND a.thumbnail is null;
commit;	  

Update product_master_prod set thumbnail ='NoImage.png' where thumbnail is null;
Commit;
Update product_master_prod set thumbnail =replace(thumbnail,' ','_') where thumbnail like '% %';
Commit;

-- create index grn on product_master_prod (manufacturerpart,manufacturerid);

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,ds.warnings,'SUFFIX' from distpart_staging ds, dist_product d
WHERE LENGTH(NVL(ds.WARNINGS,'x'))>10
AND ds.distributorid=16
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT;

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,'TAA Compliance','COMPLIANCE' from distpart_staging ds, dist_product d
WHERE nvl(ds.taa,'N')='Y'
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT; 

INSERT INTO greencompliance1
SELECT '', d.manufacturerid, d.manufacturerpart, 'TAA Compliance', 'COMPLIANCE'
FROM distpart_staging ds
JOIN dist_product d ON d.SKU = ds.distributorsku AND d.distributorid = ds.distributorid
JOIN vs_taa_countries v ON NVL(ds.countryoforigin, 'N') = v.country_code
WHERE LENGTH(NVL(ds.countryoforigin, 'N')) = 2
  AND NOT EXISTS (
    SELECT 1
    FROM distpart_staging ds2
    JOIN dist_product d2 ON d2.SKU = ds2.distributorsku AND d2.distributorid = ds2.distributorid
    WHERE d2.manufacturerpart = d.manufacturerpart
      AND countryoforigin is not null and ds2.countryoforigin in ('CN','MY','IN','RU','ID','VN','PK','IR','IQ','LK','BR')
  );
COMMIT; 

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,' - ENERGY STAR Compliance','COMPLIANCE' from distpart_staging ds, dist_product d
WHERE ds.distributorid=15 AND SUBSTR(compliance_info,3,1)<>' '
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT;  

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,' - ENERGY STAR Compliance','COMPLIANCE' from distpart_staging ds, dist_product d
WHERE ds.distributorid=2 AND UPPER(TRIM(compliance_info))='Y'
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT;

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart
,CASE substr(compliance_info,12,1) WHEN 'G' THEN ' - EPEAT Gold Compliance' WHEN 'S' THEN ' - EPEAT Silver Compliance' WHEN 'B' THEN ' - EPEAT Bronze Compliance' END
,'COMPLIANCE' from distpart_staging ds, dist_product d
WHERE ds.distributorid=15
and substr(ds.compliance_info,12,1) IN('G','S','B')
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT;


DELETE FROM greencompliance1 WHERE rowid NOT IN
(SELECT MAX(rowid) FROM greencompliance1 group by manufacturerid,manufacturerpart,specvalue,spectype );
COMMIT;



DROP TABLE greencompliance_suffix;

CREATE TABLE greencompliance_suffix AS
select manufacturerpart,manufacturerid,LISTAGG('<br> Warning:'||g.specvalue||'<br>' , ' ') WITHIN GROUP (ORDER BY manufacturerpart) sfx
from greencompliance1 g where g.spectype='SUFFIX'
and exists (select 1 from product_master_prod where manufacturerpart=g.manufacturerpart and manufacturerid=g.manufacturerid)
GROUP BY  manufacturerpart,manufacturerid;

create index grn2 on greencompliance_suffix (manufacturerpart,manufacturerid);
   
update product_master_prod i set description = (SELECT SUBSTR((TO_CLOB(NVL(i.description,''))||g.sfx),1,3990) FROM greencompliance_suffix g WHERE 1=1
AND  g.manufacturerpart=i.manufacturerpart and g.manufacturerid=i.manufacturerid )
WHERE EXISTS (SELECT 1 FROM greencompliance_suffix WHERE 1=1 AND  manufacturerpart=i.manufacturerpart and manufacturerid=i.manufacturerid);

commit;

DROP TABLE greencompliance_COMPLIANCE;

CREATE TABLE greencompliance_COMPLIANCE AS
select manufacturerpart,manufacturerid,REPLACE(LISTAGG(g.specvalue, '') WITHIN GROUP (ORDER BY manufacturerpart),' Compliance -', ',') sfx
from greencompliance1 g where g.spectype='COMPLIANCE' AND UPPER(g.specvalue) NOT LIKE '%TAA%'
and exists (select 1 from product_master_prod where manufacturerpart=g.manufacturerpart and manufacturerid=g.manufacturerid)
GROUP BY  manufacturerpart,manufacturerid;

create index grn3 on greencompliance_COMPLIANCE (manufacturerpart,manufacturerid);

update product_master_prod i set title = (SELECT SUBSTR((TO_CLOB(NVL(i.title,''))||g.sfx),1,3990) FROM greencompliance_COMPLIANCE g WHERE 1=1
AND  g.manufacturerpart=i.manufacturerpart and g.manufacturerid=i.manufacturerid )
WHERE EXISTS (SELECT 1 FROM greencompliance_COMPLIANCE WHERE 1=1 AND  manufacturerpart=i.manufacturerpart and manufacturerid=i.manufacturerid);

commit;

-- 15-07-2025
DROP TABLE greencompliance_TAA;

CREATE TABLE greencompliance_TAA AS
select manufacturerpart,manufacturerid,REPLACE(LISTAGG(g.specvalue, '') WITHIN GROUP (ORDER BY manufacturerpart),' Compliance -', ',') sfx
from greencompliance1 g where g.spectype='COMPLIANCE' AND UPPER(g.specvalue) LIKE '%TAA%'
and exists (select 1 from product_master_prod where manufacturerpart=g.manufacturerpart and manufacturerid=g.manufacturerid)
GROUP BY  manufacturerpart,manufacturerid;

create index grn4 on greencompliance_TAA (manufacturerpart,manufacturerid);

update product_master_prod i set description = (SELECT SUBSTR((TO_CLOB(NVL(i.description,''))||g.sfx),1,3990) FROM greencompliance_TAA g WHERE 1=1
AND  g.manufacturerpart=i.manufacturerpart and g.manufacturerid=i.manufacturerid AND i.description IS NOT NULL)
WHERE EXISTS (SELECT 1 FROM greencompliance_TAA WHERE 1=1 AND  manufacturerpart=i.manufacturerpart and manufacturerid=i.manufacturerid 
AND i.description IS NOT NULL);

commit;


-- drop index  grn;

-- HP Split

SET SERVEROUT ON FEED ON TIMING ON
DECLARE
	CURSOR get_shpwt IS
	SELECT d2.manufacturerpart,d2.manufacturerid,
	MAX(NVL(serial_flag,'')) serial_flag,MAX(NVL(DECODE(LENGTH(countryoforigin),2,countryoforigin,''),'')) countryoforigin 
	FROM distpart_staging d1, dist_product d2 
	WHERE d1.distributorsku=d2.sku
	AND d1.manufacturerpart=d2.manufacturerpart 
	AND(serial_flag IS NOT null
	OR LENGTH(NVL(countryoforigin,''))=2
	) GROUP BY d2.manufacturerpart,d2.manufacturerid;
	ln_cnt NUMBER:=0;

BEGIN
	BEGIN
		EXECUTE IMMEDIATE 'CREATE INDEX distpart_sku_mfr ON dist_product(sku,MANUFACTURERPART) TABLESPACE TS_INDX_NEW';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check(mfrprtid)   '||SQLERRM);
	END;
	
	BEGIN
		EXECUTE IMMEDIATE 'CREATE INDEX distpartstg_sku_mfr ON distpart_staging(DISTRIBUTORSKU,MANUFACTURERPART) TABLESPACE TS_INDX_NEW';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check(mfrprtid)   '||SQLERRM);
	END;	

	BEGIN
		EXECUTE IMMEDIATE 'CREATE INDEX mfrprtid ON product_master_prod(manufacturerpart,manufacturerid) TABLESPACE TS_INDX_NEW';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check(mfrprtid)   '||SQLERRM);
	END;

	
	FOR i IN get_shpwt
	LOOP
		BEGIN
		UPDATE product_master_prod SET 
						COO=i.countryoforigin,
						SERIAL_FLAG=i.serial_flag
		WHERE manufacturerpart=i.manufacturerpart
		AND manufacturerid=i.manufacturerid;
		ln_cnt:=ln_cnt+1;
		EXCEPTION 
		WHEN OTHERS THEN
		DBMS_OUTPUT.PUT_LINE(i.manufacturerpart||'  '||SQLERRM);
		END;
	END LOOP;
	COMMIT;
	DBMS_OUTPUT.PUT_LINE('Total '||ln_cnt||' got updated');
	
	BEGIN
		EXECUTE IMMEDIATE 'DROP INDEX mfrprtid';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check(mfrprtid) while dropping  '||SQLERRM);
	END;

	BEGIN
		EXECUTE IMMEDIATE 'DROP INDEX distpart_sku_mfr';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check(distpart_sku_mfr) while dropping  '||SQLERRM);
	END;
	
	BEGIN
		EXECUTE IMMEDIATE 'DROP INDEX distpartstg_sku_mfr';
	EXCEPTION
	WHEN OTHERS THEN
	dbms_output.put_line('Check(distpartstg_sku_mfr) while dropping  '||SQLERRM);
	END;	
	
	SELECT COUNT(1) INTO ln_cnt FROM product_master_prod WHERE NVL(weight,0)>0.01;
	DBMS_OUTPUT.PUT_LINE('partweight available for  '||ln_cnt);
	
	
END;
/

COMMIT;


update product_master_prod m
 set thumbnail=(
select distinct image_name
 from  product_content  c
 where m.manufacturerpart=c.manufacturerpart
 and c.manufacturerid=11341 and c.image_name is not null
 and rownum<2
 )
where EXISTS( select 1
 from  product_content  c
 where m.manufacturerpart=c.manufacturerpart
 and c.manufacturerid=11341 and c.image_name is not null)
  and m.thumbnail  like '%@%'
  and m.manufacturerid=372; 
 commit;
  
update product_master_prod m
 set thumbnail=(
select distinct image_name
 from  product_content  c
 where m.manufacturerpart=c.manufacturerpart
 and c.manufacturerid=372 and c.image_name is not null
 and rownum<2
 )
where EXISTS( select 1
 from  product_content  c
 where m.manufacturerpart=c.manufacturerpart
 and c.manufacturerid=372 and c.image_name is not null)
  and m.thumbnail  like '%@%'
  and m.manufacturerid=11341;
commit;  
 
update product_master_prod m
 set thumbnail=(select distinct image_name
 from  product_content  c
 where m.manufacturerpart=c.manufacturerpart
 and c.manufacturerid=m.manufacturerid and c.image_name is not null 
 and rownum<2)
where EXISTS( select 1
 from  product_content  c
 where m.manufacturerpart=c.manufacturerpart
 and c.manufacturerid=m.manufacturerid and c.image_name is not null)
  and m.thumbnail  like 'No%';
commit;

UPDATE PRODUCT_MASTER_PROD pp
SET pp.upc = (
    SELECT  upc
    FROM product_content pc
    WHERE pc.MANUFACTURERPART = pp.MANUFACTURERPART
    AND pc.manufacturerid = pp.manufacturerid
 AND PROVIDER_ID=99999 and rownum<2
    )
WHERE EXISTS (SELECT  1
    FROM product_content pc
    WHERE pc.MANUFACTURERPART = pp.MANUFACTURERPART
    AND pc.manufacturerid = pp.manufacturerid
   AND PROVIDER_ID=99999)
and upc is null;
commit;

create index prod_id on product_master_prod (productid);

BEGIN
  for c2 in
  (SELECT d.PRODUCTID,s.UPC,s.PARTWEIGHT ,s.PARTWIDTH ,s.PARTHEIGHT ,s.PARTLENGTH ,s.PARTURL,
   REPLACE(REPLACE(REPLACE(s.CATEGORYNAME,'|',' '),',',''),'&','') category
  from  product_master_prod m, dist_product d, distpart_staging s
  where m.PRODUCTID= d.PRODUCTID
  and (d.sku=s.DISTRIBUTORSKU)
  and (m.thumbnail is null or  m.thumbnail  like '%@%' or m.thumbnail  like 'No%')
  and s.PARTURL is not null  
  and s.DISTRIBUTORID=117 and d.DISTRIBUTORID=117)
Loop
BEGIN
UPDATE product_master_prod pc SET
pc.UPC      = CASE WHEN c2.UPC <> nvl(pc.UPC,'-') and c2.UPC is not null THEN c2.UPC ELSE pc.UPC END,
pc.WEIGHT   = CASE WHEN (nvl(c2.PARTWEIGHT,-2)) <> nvl(pc.WEIGHT,-1) and nvl(c2.PARTWEIGHT,0)>0 THEN (c2.PARTWEIGHT) ELSE pc.WEIGHT END, 
pc.WIDTH    = CASE WHEN (nvl(c2.PARTWIDTH,0)) <> pc.WIDTH and nvl(c2.PARTWIDTH,0)>0 THEN (nvl(c2.PARTWIDTH,0)) ELSE pc.width END,
pc.HEIGHT   = CASE WHEN (nvl(c2.PARTHEIGHT,0)) <> pc.HEIGHT and nvl(c2.PARTHEIGHT,0)>0 THEN (nvl(c2.PARTHEIGHT,0)) ELSE pc.HEIGHT END,
pc.LENGTH   = CASE WHEN (nvl(c2.PARTLENGTH,0)) <> pc.LENGTH and nvl(c2.PARTLENGTH,0)>0 THEN (nvl(c2.PARTLENGTH,0)) ELSE pc.LENGTH END,
pc.thumbnail= CASE WHEN c2.PARTURL <> nvl(pc.thumbnail,'-') and c2.PARTURL is not null THEN c2.PARTURL ELSE pc.thumbnail END,
pc.KEYWORDS = CASE WHEN c2.category <> nvl(pc.KEYWORDS,'-') and c2.category is not null THEN c2.category ELSE pc.KEYWORDS END
where pc.PRODUCTID=c2.PRODUCTID;

exception
    when no_data_found then
      dbms_output.put_line('No Product found');
    when others then
      dbms_output.put_line(sqlerrm);
END;
END LOOP;
END;
/
commit;

-- BEGIN
  -- for c3 in
  -- (SELECT d.PRODUCTID, REPLACE(REPLACE(s.CATEGORYNAME,'|',' '),',','') category
   -- from  product_master_prod m, dist_product d, distpart_staging s
   -- where m.PRODUCTID= d.PRODUCTID
   -- and d.sku=s.DISTRIBUTORSKU
   -- and s.DISTRIBUTORID=118 and d.DISTRIBUTORID=118)
-- Loop
-- BEGIN
-- UPDATE product_master_prod m SET
-- m.KEYWORDS = CASE WHEN c3.category <> nvl(m.KEYWORDS,'-') and c3.category is not null THEN c3.category ELSE m.KEYWORDS END
-- where m.PRODUCTID=c3.PRODUCTID;

-- exception
    -- when no_data_found then
      -- dbms_output.put_line('No Product found');
    -- when others then
      -- dbms_output.put_line(sqlerrm);
-- END;
-- END LOOP;
-- END;
-- /
-- commit;

BEGIN
  for c3 in
  (SELECT d.PRODUCTID, s.imageurl
  from  product_master_prod m, dist_product d, distpart_staging s
  where m.PRODUCTID= d.PRODUCTID
  and d.sku=s.DISTRIBUTORSKU
  and (m.thumbnail is null or  m.thumbnail  like '%@%' or m.thumbnail  like 'No%')
  and s.imageurl is not null
  and s.DISTRIBUTORID=118 and d.DISTRIBUTORID=118)
Loop
BEGIN
UPDATE product_master_prod m SET m.thumbnail = c3.imageurl
where m.PRODUCTID=c3.PRODUCTID;

exception
    when no_data_found then
      dbms_output.put_line('No Product found');
    when others then
      dbms_output.put_line(sqlerrm);
END;
END LOOP;
END;
/
commit;

drop index prod_id;

update PRODUCT_MASTER_PROD set thumbnail= 'scnrc_icon_ciscomerakilicenses.jpg'
where subcategoryname='Software Licensing'
and manufacturerid=156 and  UPPER(thumbnail) not like 'THUMB_%' and   UPPER(thumbnail) not like 'LARGE_%' 
and (UPPER(title) like '%MERAKI%' OR
UPPER(DESCRIPTION) like '%MERAKI%')
and thumbnail not like 'scnrc_icon_%';

commit;

UPDATE product_master_prod m
SET title = (
    SELECT PARTDESCRIPTION
    FROM dist_product c
    WHERE m.manufacturerpart = c.manufacturerpart
    AND distributorid = 89
    AND c.PARTDESCRIPTION IS NOT NULL 
	and rownum<2) 
WHERE EXISTS (
    SELECT 1
    FROM dist_product c
    WHERE m.manufacturerpart = c.manufacturerpart
    AND distributorid = 89
    AND c.PARTDESCRIPTION IS NOT NULL
)
AND UPPER(m.title) NOT LIKE '%SKILCRAFT%'
AND UPPER(m.title) NOT LIKE '%ABILITYONE%'
AND m.manufacturerid = 6329;

commit;

UPDATE product_master_prod a
SET a.usagegroup = (
    SELECT b.usagegroup
    FROM dist_product b
    WHERE a.partid=b.partid
    AND b.usagegroup is not null
    and rownum<2)
where EXISTS (SELECT 1
      FROM dist_product b
	  where a.partid=b.partid
	  AND b.usagegroup is not null)
	  AND a.usagegroup IS NULL ;  
commit; 

update  PRODUCT_MASTER_PROD set thumbnail='thumb_1069708325.jpg'
where manufacturerpart='956-000007' and manufacturerid=478 ;  
commit;

SET DEFINE OFF;

drop table ETILIZE_SPECS_Screen;

create table ETILIZE_SPECS_Screen as select distinct * fROM ETILIZE_SPECS WHERE
productid in (Select productid from   product_master_prod where categoryid=10368  and subcategoryid=10801 )
and spechead='Screen Size' and specgroup='Display & Graphics' ;

create index psdf on   ETILIZE_SPECS_Screen(productid);


UPDATE product_master_prod p
SET p.title = p.title || ' Display ' ||
              (SELECT MAX(e.SPECVALUE)
               FROM ETILIZE_SPECS_Screen e
               WHERE e.PRODUCTID = p.productid)
WHERE p.productid > 0
  AND p.title NOT LIKE '%"%'
  AND p.title NOT LIKE '%inch%'
  AND p.categoryid = 10368
  AND p.subcategoryid = 10801
  AND EXISTS (SELECT 1
              FROM ETILIZE_SPECS_Screen e
              WHERE e.PRODUCTID = p.productid);

commit;

update PRODUCT_MASTER_PROD set usagegroup = '1-DELL ONLY',USAGEFLAG='VAR'
where upper(manufacturerpart) like 'DELL%' AND  MANUFACTURERID!=1109 ;
commit;

update product_master_prod  SET usagegroup='99-XCLUDE_IN_STORE'
WHERE manufacturerid=3233;
COMMIT; 

UPDATE PRODUCT_MASTER_PROD set description=REPLACE(description, 'TAA Compliance','')
where COO IN ('CN','MY') and description like '%TAA Compliance' AND description IS NOT NULL ;    
COMMIT;	

UPDATE PRODUCT_MASTER_PROD set description=REPLACE(description, 'TAA compliant','')
where COO IN ('CN','MY') and description like '%TAA compliant%' AND description IS NOT NULL ;    
COMMIT;

UPDATE PRODUCT_MASTER_PROD set description=REPLACE(description, 'TAA Compliance','')
where COO IN ('IN','RU','ID','VN','PK','IR','IQ','LK','BR') and description like '%TAA Compliance' AND description IS NOT NULL ;
COMMIT;

UPDATE PRODUCT_MASTER_PROD SET LENGTH=0,WIDTH=0,HEIGHT=0,WEIGHT=0
WHERE manufacturerpart  IN ('STACK-T3A-3M-M','STACK-T3A-1M-M')
AND  manufacturerid=156;
commit;

update product_master_prod set THUMBNAIL='cisco_meraki_logo.jpg'
where upper(title) like '%MERAKI%' AND THUMBNAIL in  ('@CiscoLogo.jpg','NoImage.png') and manufacturerid=156;
commit;

UPDATE product_master_prod 
SET title=REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(UPPER(title),'- TAA COMPLIANT - ',''),'- TAA COMPLIANT',''),
          'TAA COMPLIANCE',''),'TAA COMPLIANT',''),'TAA COMPLIANAT',''),'TAA COMPLIAN',''),'TAA COMPLIA','')
		  WHERE title IS NOT NULL AND description IS NOT NULL AND UPPER(title) LIKE '%TAA COMPLIA%' 
		  AND UPPER(description) LIKE '%TAA COMPLIA%';
COMMIT;

UPDATE product_master_prod
SET title =REPLACE(REPLACE(REPLACE(REPLACE(UPPER(title),'- TAA COMPLIANT', ''),'TAA COMPLIANT', ''),'TAA COMPLIAINT', ''),'TAA COMPLIAT', '')
WHERE COO IN ('CN','MY') AND title IS NOT NULL
AND ( UPPER(title) LIKE '%TAA COMPLIAINT%'
     OR UPPER(title) LIKE '%TAA COMPLIAT%'
     OR UPPER(title) LIKE '%TAA COMPLIANT%'
     OR UPPER(title) LIKE '%- TAA COMPLIA%'
  );
COMMIT;

UPDATE product_master_prod SET thumbnail='@ZebraLogo.jpg'
WHERE manufacturerid=953 and upper(thumbnail) like 'SCNRC_ICON%';
commit;

UPDATE product_master_prod SET thumbnail='@SPECTRLINK_LOGO.jpg'
WHERE manufacturerid=7304 and upper(thumbnail) like 'SCNRC_ICON%'; 
commit;

UPDATE PRODUCT_MASTER_PROD p
SET p.description = TRIM(REPLACE(p.description, 'TAA Compliance', ''))
WHERE p.description IS NOT NULL
  AND UPPER(p.description) LIKE '%TAA COMP%'
  AND EXISTS (
        SELECT 1
        FROM etilize_specs e
        WHERE e.productid = p.productid
          AND e.spechead = 'TAA Compliant'
          AND e.specvalue = 'No'
      ); 

COMMIT;

SET DEFINE ON;

EXIT;
