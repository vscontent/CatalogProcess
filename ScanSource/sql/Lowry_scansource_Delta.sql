
INSERT INTO distpart_staging
SELECT * FROM distpart_staging_ss_lowry d
WHERE NOT EXISTS (SELECT 1 FROM distpart_staging WHERE distributorid=76 AND UPPER(TRIM(distributorsku))=d.distributorsku);
COMMIT;

EXIT;
