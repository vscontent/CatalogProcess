set head off
set feed off
set tab off
SET SPACE 0
SET PAGESIZE 0
SET TRIMSPOOL ON
SET LINE 500

spool K:\catalog\Essendant\data\essen.bat 
select 'curl -o Essendant_pain.txt -L ftp://VARSTRET:K287YTG3@sftp.ussco.com/'||'"'||'MASTER ITEM FILE_'||to_char(sysdate-1,'YYYYMMDD')||'*.txt'||'"' from dual;



spool off;


quit;

