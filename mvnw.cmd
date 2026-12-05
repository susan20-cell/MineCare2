@echo off
where mvn >nul 2>nul
if not errorlevel 1 (
  call mvn %*
  exit /b %ERRORLEVEL%
)
set MAVEN_VERSION=3.9.9
set CACHE=%USERPROFILE%\.minecare-maven\apache-maven-%MAVEN_VERSION%
if not exist "%CACHE%\bin\mvn.cmd" (
  if not exist "%USERPROFILE%\.minecare-maven" mkdir "%USERPROFILE%\.minecare-maven"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$u='https://archive.apache.org/dist/maven/maven-3/%MAVEN_VERSION%/binaries/apache-maven-%MAVEN_VERSION%-bin.zip'; Invoke-WebRequest $u -OutFile $env:TEMP\minecare-maven.zip; Expand-Archive -Force $env:TEMP\minecare-maven.zip '%USERPROFILE%\.minecare-maven'"
  if errorlevel 1 exit /b 1
)
call "%CACHE%\bin\mvn.cmd" %*
