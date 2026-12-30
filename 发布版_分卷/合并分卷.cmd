@echo off
setlocal
cd /d "%~dp0"
echo Merging parts...
if exist "merged.zip" del /f /q "merged.zip"
copy /b "*.zip.0*" "merged.zip" >nul
if errorlevel 1 (
  echo Merge failed.
  pause
  exit /b 1
)
echo.
echo Merge complete: merged.zip
echo Expected SHA256: 99F92B43478EFF95E10A7F5DFFDFF3F000A49C716F72B996A73750EE591FE256
certutil -hashfile "merged.zip" SHA256
echo.
pause