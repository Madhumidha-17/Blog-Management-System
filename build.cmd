@echo off
setlocal
set "MAVEN_VERSION=3.9.6"
set "MAVEN_DIR=%~dp0.maven"
set "ZIP_PATH=%MAVEN_DIR%\apache-maven-%MAVEN_VERSION%-bin.zip"
set "BIN_DIR=%MAVEN_DIR%\apache-maven-%MAVEN_VERSION%"

if not exist "%MAVEN_DIR%" mkdir "%MAVEN_DIR%"

if not exist "%BIN_DIR%\bin\mvn.cmd" (
    echo Downloading Maven %MAVEN_VERSION%...
    powershell -ExecutionPolicy Bypass -Command "[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/%MAVEN_VERSION%/binaries/apache-maven-%MAVEN_VERSION%-bin.zip' -OutFile '%ZIP_PATH%'"
    echo Extracting Maven...
    powershell -ExecutionPolicy Bypass -Command "Expand-Archive -Path '%ZIP_PATH%' -DestinationPath '%MAVEN_DIR%'"
    if exist "%ZIP_PATH%" del "%ZIP_PATH%"
)

echo Building project...
set "MAVEN_OPTS=-Djavax.net.ssl.trustStoreType=Windows-ROOT -Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true"
call "%BIN_DIR%\bin\mvn.cmd" %*
