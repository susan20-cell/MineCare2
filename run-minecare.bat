@echo off
call mvnw.cmd -pl launcher -am install
if errorlevel 1 exit /b 1
call mvnw.cmd -pl launcher exec:java
