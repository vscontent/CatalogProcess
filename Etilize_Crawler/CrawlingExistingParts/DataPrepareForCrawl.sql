
UPDATE etilize_product e SET last_crawl=SYSDATE-7
WHERE EXISTS (SELECT 1 FROM product_crawler p WHERE p.status NOT IN (0,-1) AND p.MANUFACTURERID=e.MANUFACTURERID AND p.MANUFACTURERPART=e.mfgpartno);

COMMIT;

TRUNCATE TABLE product_crawler;
INSERT INTO product_crawler (MANUFACTURERID,MANUFACTURERPART,SOURCE,STATUS)
SELECT MANUFACTURERID,mfgpartno,1,0 FROM etilize_product e WHERE EXISTS
(SELECT 1 FROM product_master_prod WHERE contentproductid=e.productid )
AND trunc(NVL(LASTUPDATED,SYSDATE-366))<trunc(SYSDATE-90)
AND NVL(large_image_name,thumbnail_image_name) IS NULL
AND TRUNC(NVL(e.last_crawl,SYSDATE))<TRUNC(SYSDATE-90) 
AND ROWNUM<200000;

COMMIT;

EXIT;