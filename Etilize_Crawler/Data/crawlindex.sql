
CREATE INDEX et_available_part ON etilize_available_mfrpart(manufacturerpart);

TRUNCATE TABLE product_crawler;

CREATE INDEX et_crawl_mfrpart ON dist_product(manufacturerpart);

INSERT INTO product_crawler
SELECT  DISTINCT MANUFACTURERID,manufacturerpart,1,0,''
FROM etilize_available_mfrpart e where EXISTS
(SELECT 1 FROM product_master_prod where manufacturerpart=e.manufacturerpart and ((thumbnail is null )or ( thumbnail  like '%@%') or ( thumbnail  like 'No%' ) ))
AND NOT EXISTS
(SELECT 1 FROM etilize_product where mfgpartno=e.manufacturerpart and manufacturerid = e.manufacturerid);
commit;

DROP INDEX et_crawl_mfrpart;

exit;