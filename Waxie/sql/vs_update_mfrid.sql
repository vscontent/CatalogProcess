

UPDATE dist_product d SET manufacturerid=(SELECT manufacturerid FROM manufactureralias WHERE LOWER(vendorname)=LOWER(d.vendorname) AND manufacturerid IS NOT NULL
AND ROWNUM<2)
WHERE  manufacturerid is null
AND EXISTS (SELECT 1 FROM manufactureralias WHERE LOWER(vendorname)=LOWER(d.vendorname) AND manufacturerid IS NOT NULL)
AND rownum<1000000;
COMMIT;
