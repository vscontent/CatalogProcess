set head off
set feed off
set tab off
SET SPACE 0
SET PAGESIZE 0
SET TRIMSPOOL ON
SET LINE 500


spool K:\catalog\Waxie\data\wax.bat


select
'curl_sftp_V2 -m 180 -u "vs7401":"PQ!5^L7A1(df" sftp://209.190.160.235/upload/ENVOY_CATALOG_'||to_char(sysdate-1,'yyyymmdd')||'.csv'
||' --insecure -o waxie.csv'
from dual;



spool off;


quit;
