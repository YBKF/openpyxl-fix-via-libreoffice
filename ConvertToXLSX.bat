@echo off

echo %~1 being converted...

if "%~1"=="" (
    echo "[Error]: Please drag the file onto this script."
    echo Press any key to exit...
    pause >nul
    exit /b 1
)

set "inputFile=%~1"
set "inputDir=%~dp1"
set "inputName=%~n1"
set "inputExt=%~x1"

set "outputDir=%inputDir%_fixed"
if not exist "%outputDir%" mkdir "%outputDir%"

set "sofficePath=NUL"

:: Auto detect LibreOffice
if exist "%PROGRAMFILES%\LibreOffice\program\soffice.exe" (
    set "sofficePath=%PROGRAMFILES%\LibreOffice\program\soffice.exe"
) else if exist "%PROGRAMFILES(X86)%\LibreOffice\program\soffice.exe" (
    set "sofficePath=%PROGRAMFILES(X86)%\LibreOffice\program\soffice.exe"
) else if exist "%LOCALAPPDATA%\Programs\LibreOffice\program\soffice.exe" (
    set "sofficePath=%LOCALAPPDATA%\Programs\LibreOffice\program\soffice.exe"
)

if "%sofficePath%"==NUL (
    echo " soffice.exe"
    echo Press any key to exit...
    pause >nul
    exit /b 1
)

set "outputFile=%outputDir%\%inputName%.xlsx"

echo InputFile: %inputFile%
echo OutputFile: %outputFile%
echo soffice: %sofficePath%
echo.

"%sofficePath%" --headless --convert-to xlsx --outdir "%outputDir%" "%inputFile%"

if exist "%outputFile%" (
    echo Conversion successful, output file saved to: %outputFile%
) else (
    echo Conversion failed
    echo Please check if input file format is supported for conversion (e.g. .csv, .ods, .xls, etc.)
)

echo.
echo Press any key to exit...
pause >nul
