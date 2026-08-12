@echo off


setlocal

set "INPUT=%~1"
if "%INPUT%"=="" set "INPUT=%~dp0products_data.json"

set "OUTPUT=%~dp0products_flat.csv"

echo Converting: %INPUT%
echo Output:     %OUTPUT%
echo.

node "%~dp0convert_products.js" "%INPUT%" "%OUTPUT%"

if errorlevel 1 (
    echo.
    echo Conversion FAILED. See error above.
) else (
    echo.
    echo Conversion complete.
)

pause
