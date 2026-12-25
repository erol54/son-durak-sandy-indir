@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist parca0 goto eksik
if not exist parca1 goto eksik
echo Dosyalar birlestiriliyor...
copy /b parca0+parca1 Son-Durak-Sandy-Kurulum.exe >nul
certutil -hashfile Son-Durak-Sandy-Kurulum.exe SHA256 | find /i "2b9b1cf7edce534e4f4eb80272be217f82b1f696e22d40e111d4b266a502bc3a" >nul
if errorlevel 1 goto bozuk
start "" Son-Durak-Sandy-Kurulum.exe
exit /b
:eksik
echo Once ZIP dosyasini klasore cikar, sonra KUR.bat dosyasini ac.
pause
exit /b
:bozuk
echo Indirme eksik kalmis. ZIP dosyasini yeniden indir.
del Son-Durak-Sandy-Kurulum.exe
pause
