set head off
set feed off
set tab off
SET SPACE 0
SET PAGESIZE 0
SET TRIMSPOOL ON
SET LINE 500


spool K:\catalog\BandH\data\BH.bat


select
'curl -o bandh.txt -u vsbandh:ASD@1234 -L ftp://ftp.varconnect.com/issi_catalog_feed_'||to_char(sysdate-1,'yyyymmdd')||'.txt'
from dual;



spool off;


quit;
