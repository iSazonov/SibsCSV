@echo off
chcp 65001 > nul

set "REPORT_DIR=%~dp0distrib\TestResults"
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%"
set "MODULE_DIR=%~dp0distrib\Module\SibsCSV"

dotnet build

if %errorlevel% neq 0 (
    echo.
    echo Compile error!
    exit /b %errorlevel%
)

if /i "%~1"=="-orig" (
    pwsh.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Transcript -Path '%REPORT_DIR%\TestResults.log' -Force | Out-Null; $SibsCSVToRun = ''; Invoke-Pester -Path '%~dp0tests' -OutputFile '%REPORT_DIR%\TestResults.xml' -OutputFormat NUnitXml; $exitCode = $LASTEXITCODE; Stop-Transcript | Out-Null; exit $exitCode"

    echo.
    echo The tests are performed for 'Microsoft.PowerShell.Utility' module.
    echo.

) else (
    pwsh.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Transcript -Path '%REPORT_DIR%\TestResults.log' -Force | Out-Null; $SibsCSVToRun = '%MODULE_DIR%'; Invoke-Pester -Path '%~dp0tests' -OutputFile '%REPORT_DIR%\TestResults.xml' -OutputFormat NUnitXml; $exitCode = $LASTEXITCODE; Stop-Transcript | Out-Null; exit $exitCode"

    echo.
    echo The tests are performed for 'SibsCSV' module.
    echo.
)


if %errorlevel% neq 0 (
    echo.
    echo The tests ended with errors! The reports are saved in %REPORT_DIR%
    exit /b %errorlevel%
)

echo.
echo The tests are passed! The reports are saved in %REPORT_DIR%
