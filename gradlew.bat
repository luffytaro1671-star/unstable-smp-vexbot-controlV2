@echo off
setlocal
set "GRADLE_VERSION=8.12"
set "GRADLE_DIST_URL=https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip"
if "%GRADLE_USER_HOME%"=="" (set "GH=%USERPROFILE%\.gradle") else (set "GH=%GRADLE_USER_HOME%")
set "CACHE_DIR=%GH%\wrapper\dists\gradle-%GRADLE_VERSION%-bin"

if not exist "%CACHE_DIR%\gradle-%GRADLE_VERSION%\bin\gradle.bat" (
    mkdir "%CACHE_DIR%" 2>nul
    powershell -NoProfile -Command "Invoke-WebRequest -Uri '%GRADLE_DIST_URL%' -OutFile '%CACHE_DIR%\gradle.zip'; Expand-Archive -Path '%CACHE_DIR%\gradle.zip' -DestinationPath '%CACHE_DIR%' -Force; Remove-Item '%CACHE_DIR%\gradle.zip'"
)

"%CACHE_DIR%\gradle-%GRADLE_VERSION%\bin\gradle.bat" -p "%~dp0" %*
endlocal
