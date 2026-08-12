
execute UPDTMFR_IMG;
execute UPD_PART_IMG;

Update product_master_prod set thumbnail ='NoImage.png' where thumbnail is null;
Commit;
Update product_master_prod set thumbnail =replace(thumbnail,' ','_') where thumbnail like '% %';
Commit;

create index grn on product_master_prod (manufacturerpart,manufacturerid);

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,ds.warnings,'SUFFIX' from distpart_staging ds, dist_product d
WHERE LENGTH(NVL(ds.WARNINGS,'x'))>10
AND ds.distributorid=16
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT;

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,' - TAA Compliance','COMPLIANCE' from distpart_staging ds, dist_product d
WHERE nvl(ds.taa,'N')='Y'
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid;
COMMIT;   

INSERT INTO greencompliance1
SELECT '',d.manufacturerid,d.manufacturerpart,' - TAA Compliance','COMPLIANCE' from distpart_staging ds, dist_product d, vs_taa_countries v
WHERE LENGTH(NVL(ds.countryoforigin,'N'))=2
AND d.SKU=ds.distributorsku
AND d.distributorid=ds.distributorid
AND NVL(ds.countryoforigin,'N')=v.country_code;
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
from greencompliance1 g where g.spectype='COMPLIANCE'
and exists (select 1 from product_master_prod where manufacturerpart=g.manufacturerpart and manufacturerid=g.manufacturerid)
GROUP BY  manufacturerpart,manufacturerid;

create index grn3 on greencompliance_COMPLIANCE (manufacturerpart,manufacturerid);

update product_master_prod i set title = (SELECT SUBSTR((TO_CLOB(NVL(i.title,''))||g.sfx),1,3990) FROM greencompliance_COMPLIANCE g WHERE 1=1
AND  g.manufacturerpart=i.manufacturerpart and g.manufacturerid=i.manufacturerid )
WHERE EXISTS (SELECT 1 FROM greencompliance_COMPLIANCE WHERE 1=1 AND  manufacturerpart=i.manufacturerpart and manufacturerid=i.manufacturerid);

commit;

drop index  grn;

-- HP Split

SET SERVEROUT ON FEED ON TIMING ON
DECLARE
	CURSOR get_shpwt IS
	SELECT d2.manufacturerpart,d2.manufacturerid,ROUND(MAX(NVL(partweight,0)),2) partweight,ROUND(MAX(NVL(partlength,0)),2) partlength,ROUND(MAX(NVL(partwidth,0)),2) partwidth,ROUND(MAX(NVL(partheight,0)),2) partheight,
	ROUND(MAX(NVL(shipweight,0)),2) shipweight,ROUND(MAX(NVL(shiplength,0)),2) shiplength,ROUND(MAX(NVL(shipwidth,0)),2) shipwidth,ROUND(MAX(NVL(shipheight,0)),2) shipheight
	,MAX(NVL(serial_flag,'')) serial_flag,MAX(NVL(DECODE(LENGTH(countryoforigin),2,countryoforigin,''),'')) countryoforigin 
	FROM distpart_staging d1, dist_product d2 
	WHERE d1.distributorsku=d2.sku
	AND d1.manufacturerpart=d2.manufacturerpart 
	AND(partweight IS NOT NULL
	OR partlength  IS NOT NULL
	OR partwidth  IS NOT NULL
	OR partheight  IS NOT NULL
	OR shipweight IS NOT NULL
	OR shiplength IS NOT NULL
	OR shipwidth IS NOT NULL
	OR shipheight IS NOT null
	OR serial_flag IS NOT null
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
		UPDATE product_master_prod SET weight=GREATEST(i.partweight,nvl(weight,0),i.shipweight),
						length=GREATEST(i.partlength,nvl(length,0),i.shiplength),
						width=GREATEST(i.partwidth,nvl(width,0),i.shipwidth),
						height=GREATEST(i.partheight,nvl(height,0),i.shipheight),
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


EXIT;
