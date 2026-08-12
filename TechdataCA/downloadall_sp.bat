rem sqlplus mst2/mst2@vscatlog @todaysbatch_sp.sql
CALL td_sp.bat
ren TD_CA_PART.txt products.txt
rem mv products.txt K:\catalog\TechdataCA\Data\
