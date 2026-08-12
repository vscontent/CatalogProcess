rem del waxie_lastweek.csv
rem rename waxie.csv waxie_lastweek.csv

rem sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\Waxie\data\wax.sql
rem call wax.bat

REM echo off
REM if exist K:\catalog\Waxie\data\waxie.csv goto yesfile
REM if not exist K:\catalog\Waxie\data\waxie.csv goto nofile
REM goto end
REM :yesfile
REM echo FILE EXISTS PROCESSING
REM goto end
REM :nofile
REM echo FILE DOES NOT EXIST PROCESSING
REM rename waxie_lastweek.csv waxie.csv
REM goto end
REM :end

cd..
cd bat
call waxie.bat