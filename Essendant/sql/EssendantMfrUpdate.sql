DECLARE
                                         
CURSOR get_mfr IS
SELECT substr(DISTRIBUTORSKU,1,3) mfrcode,count(1) FROM distpart_staging where distributorid=72 and manufacturername is null
GROUP BY substr(DISTRIBUTORSKU,1,3) ORDER BY 2 DESC;

lv_mfrname VARCHAR2(100);             
ln_error NUMBER;

BEGIN
    
	EXECUTE IMMEDIATE ('create index dps_ix1 on distpart_staging (distributorid,DISTRIBUTORSKU) tablespace TS_INDX_NEW');
	
	FOR i IN get_mfr LOOP
	       
	    ln_error:=0;
	    lv_mfrname:='';
	             
	    BEGIN
		SELECT manufacturername INTO lv_mfrname FROM  (
		SELECT  MANUFACTURERNAME,count(1)from distpart_staging where distributorid=72 and substr(DISTRIBUTORSKU,1,3)=i.mfrcode AND manufacturername is not null
		GROUP BY MANUFACTURERNAME ORDER BY 2 DESC) WHERE ROWNUM<2;
		EXCEPTION 
		WHEN OTHERS THEN
		ln_error:=1;
		END;       
		
		IF ln_error=0 THEN
     	  UPDATE distpart_staging SET manufacturername=lv_mfrname,filler5='NOMFR' where distributorid=72 and manufacturername is null AND substr(DISTRIBUTORSKU,1,3)=i.mfrcode;
     	  COMMIT;
     	END IF;
	
	END LOOP;
	EXECUTE IMMEDIATE ('drop index dps_ix1');
END;

/

COMMIT;

exit;