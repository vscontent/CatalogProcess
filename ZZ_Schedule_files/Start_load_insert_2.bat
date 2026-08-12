k:
cd K:\catalog\ZZ_Schedule_files
del K:\catalog\ZZ_Schedule_files\loadinfo_lastweek_2.log
ren K:\catalog\ZZ_Schedule_files\loadinfo_2.log loadinfo_lastweek_2.log
call downld_insert_2.bat > K:\catalog\ZZ_Schedule_files\loadinfo_2.log
