SET serveroutput ON feed ON;
SET pagesize 100;

-- SELECT distributorid, COUNT(1) FROM distpart_staging GROUP BY distributorid ORDER BY 1;

SELECT
    dt.distributorid,
    dt.distributorname,
    dl.tot_count AS lastweek,
    dt.tot_count AS thisweek,
    (dt.tot_count - dl.tot_count) AS diff,
    ROUND(
        (dt.tot_count - dl.tot_count) / NULLIF(dl.tot_count,0)
    , 2) AS diff_percentage
FROM
    (
        SELECT d1.distributorid,
               d1.distributorname,
               COUNT(1) tot_count
        FROM distributor d1
        JOIN distpart_staging d2
          ON d1.distributorid = d2.distributorid
        GROUP BY d1.distributorid, d1.distributorname
    ) dt
JOIN
    (
        SELECT d1.distributorid,
               d1.distributorname,
               COUNT(1) tot_count
        FROM distributor d1
        JOIN distpart_staging_old d2
          ON d1.distributorid = d2.distributorid
        GROUP BY d1.distributorid, d1.distributorname
    ) dl
ON dl.distributorid = dt.distributorid
ORDER BY dt.distributorid;

exit;



