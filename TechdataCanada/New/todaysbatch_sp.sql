set feedback off;
set term off;
set pagesize 0;
spool td_sp.bat ;
SELECT 	'call d_sp ' ||
	'"' || nvl(username,'0') ||  '"' ||
	' ' ||
	'"' || nvl(password,'0') ||  '"' ||
	' ' ||
	nvl(varcompanyid,0)
from  	TDATA_CA_FILES;
spool off;
quit;
