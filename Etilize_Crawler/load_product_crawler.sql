---once the single cycle completed TRUNCATE the product_crawler

--truncate table product_crawler;

WITH result_data AS (
    SELECT c.day_name,
           CASE
               WHEN p.status = 3 THEN 'FAILED'
               WHEN EXISTS (
                        SELECT 1
                        FROM product_content pc
                        JOIN mfr_mapping em
                          ON pc.manufacturerid = em.manufacturerid
                       WHERE em.et_manufacturerid = p.manufacturerid
                         AND pc.manufacturerpart = p.manufacturerpart
                    )
               THEN 'UPDATED_PRODUCT'
               ELSE 'NEW_PRODUCT'
           END AS result_type
    FROM product_crawler p
    JOIN mfr_mapping e
      ON p.manufacturerid = e.et_manufacturerid
    JOIN product_master_prod m
      ON m.manufacturerid = e.manufacturerid
     AND m.manufacturerpart = p.manufacturerpart
    JOIN crawler_category c
      ON c.categoryid = m.categoryid
    WHERE p.status IN (2, 3)
)
SELECT day_name,
       result_type,
       COUNT(*) cnt
FROM result_data
GROUP BY day_name,
         result_type
ORDER BY day_name,
         result_type;

INSERT INTO product_crawler
(MANUFACTURERID,
 MANUFACTURERPART,
 source
)
SELECT  distinct
e.et_manufacturerid AS et_manufacturerid,
m.manufacturerpart  AS manufacturerpart,
1                   AS source
from product_master_prod m
JOIN mfr_mapping e
ON m.manufacturerid = e.manufacturerid
WHERE trunc(sysdate) - trunc(m.enteredon) < 1110
AND m.productid <> 0
and (m.categoryid in (select categoryid from crawler_category c where day_name=(select 'Day'||(validvalue)
from fieldlist where fieldname='CRAWLDAY')));

COMMIT;

UPDATE fieldlist
SET validvalue =
    CASE
        WHEN validvalue + 1 = 10 THEN 1
        ELSE validvalue + 1
    END
WHERE fieldname = 'CRAWLDAY';

COMMIT;

EXIT;
