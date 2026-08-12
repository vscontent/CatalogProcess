SET serveroutput ON feed ON;
SET pagesize 100;

SELECT distributorid, COUNT(1) 
FROM distpart_staging
GROUP BY distributorid
ORDER BY 1;

exit;



