
INSERT INTO product_master (partid,contentproviderid,contentproductid,manufacturerid,manufacturerpart,manufacturersku,usagegroup,usageflag,enteredon,lastmodifiedon,isactive)
SELECT partid.nextval,0,0,MANUFACTURERID,MANUFACTURERPART,MANUFACTURERSKU,USAGEGROUP,USAGEFLAG,sysdate,sysdate,1 FROM(
SELECT MIN(manufacturerpart) manufacturerpart,MIN(manufacturerid) manufacturerid,manufacturersku,MIN(usagegroup) usagegroup,MIN(usageflag) usageflag,sysdate,sysdate,1 
FROM dist_product e
WHERE   NVL(e.manufacturerid,0)<>0
        AND NOT EXISTS(SELECT 1 FROM product_master WHERE manufacturersku=e.manufacturersku AND manufacturerid=e.manufacturerid
        AND (CASE WHEN usagegroup='5-REFURBISHED' THEN 1
        WHEN usagegroup='5-INTERNATIONAL' THEN 2
        WHEN usagegroup='6-REMANUFACTURED' THEN 3
        ELSE 4 END)=(CASE WHEN e.usagegroup='5-REFURBISHED' THEN 1
                    WHEN e.usagegroup='5-INTERNATIONAL' THEN 2
                    WHEN e.usagegroup='6-REMANUFACTURED' THEN 3
                    ELSE 4 END)
        )
GROUP BY manufacturersku,manufacturerid
        ,(CASE WHEN usagegroup='5-REFURBISHED' THEN 1
        WHEN usagegroup='5-INTERNATIONAL' THEN 2
        WHEN usagegroup='6-REMANUFACTURED' THEN 3
        ELSE 4 END)
) t;
COMMIT;

UPDATE dist_product e SET partid=(select partid  FROM product_master WHERE manufacturersku=e.manufacturersku AND manufacturerid=e.manufacturerid
        AND (CASE WHEN usagegroup='5-REFURBISHED' THEN 1
        WHEN usagegroup='5-INTERNATIONAL' THEN 2
        WHEN usagegroup='6-REMANUFACTURED' THEN 3
        ELSE 4 END)=(CASE WHEN e.usagegroup='5-REFURBISHED' THEN 1
                    WHEN e.usagegroup='5-INTERNATIONAL' THEN 2
                    WHEN e.usagegroup='6-REMANUFACTURED' THEN 3
                    ELSE 4 END));
COMMIT;


UPDATE product_master e SET manufacturername=(SELECT manufacturername FROM manufacturer m WHERE manufacturerid=e.manufacturerid)
WHERE 1=1
AND EXISTS(SELECT 1 FROM manufacturer m WHERE manufacturerid=e.manufacturerid);

COMMIT;

create index  inx_dp_partid on dist_product (partid) nologging tablespace TS_INDX_NEW;

DELETE FROM greencompliance1 g
WHERE EXISTS (SELECT 1 FROM PRODUCT_MASTER_PROD P
WHERE p.manufacturerpart=g.manufacturerpart AND  g.manufacturerid=p.manufacturerid  
and p.coo in ('CN','MY','IN','RU','ID','VN','PK','IR','IQ','LK','BR') and upper(description) like '%TAA COMPLIA%')
and  g.SPECVALUE='TAA Compliance';
commit;

EXIT;
