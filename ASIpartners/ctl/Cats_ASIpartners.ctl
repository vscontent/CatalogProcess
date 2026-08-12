LOAD DATA
INFILE 'K:\catalog\ASIpartners\Data\CategoryAndSubCategory.csv'
APPEND
INTO TABLE Category_staging
FIELDS TERMINATED BY ','  optionally enclosed by '"' trailing nullcols
(
DISTID constant 87
,GROUPID
,CATEGORYID
,GROUPNAME
,CATEGORYNAME
)