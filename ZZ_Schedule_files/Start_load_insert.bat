k:
cd K:\catalog\ZZ_Schedule_files
del K:\catalog\ZZ_Schedule_files\loadinfo_lastweek.log
ren K:\catalog\ZZ_Schedule_files\loadinfo.log loadinfo_lastweek.log
call downld_insert.bat > K:\catalog\ZZ_Schedule_files\loadinfo.log
