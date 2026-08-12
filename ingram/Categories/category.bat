del NEWCATS_lastweek.TXT
ren NEWCATS.TXT NEWCATS_lastweek.TXT
curl -o NEWCATS.TXT -L ftp://SAMPLE:SAMP@ftpsecure.ingrammicro.com//FUSION/US/NEWCATS/NEWCATS.TXT

sqlldr USERID=mst2/mst2@vscatlog CONTROL=K:\catalog\ingram\Categories\category.ctl LOG=K:\catalog\ingram\Categories\category.log ERRORS=2000 readsize=1000000 silent=feedback direct = TRUE

sqlplus mst2/mst2@vscatlog @K:\catalog\ingram\Categories\update.sql