@echo off
REM Run Tomcat in THIS window so you see errors and the server keeps running.
REM Do not close this window while using the app. Press Ctrl+C here to stop Tomcat.
set "TOMCAT=%~dp0apache-tomcat-9.0.117"
if not exist "%TOMCAT%\bin\catalina.bat" (
  echo Tomcat not found at: %TOMCAT%
  pause
  exit /b 1
)
if not defined JAVA_HOME set "JAVA_HOME=C:\Program Files\Java\jdk-25.0.2"
if not exist "%JAVA_HOME%\bin\java.exe" (
  echo JAVA_HOME is wrong: %JAVA_HOME%
  echo Edit this file: set JAVA_HOME to your JDK folder ^(contains bin\java.exe^).
  pause
  exit /b 1
)
rem Force Tomcat paths so a wrong CATALINA_HOME from Windows does not break startup.
set "CATALINA_HOME=%TOMCAT%"
set "CATALINA_BASE=%TOMCAT%"
echo.
echo Starting Tomcat... Wait until you see: Server startup in ... milliseconds
echo Then open: http://localhost:8080/SmartSaver/
echo.
echo Leave this window open. To stop the server: press Ctrl+C in this window.
echo.
call "%TOMCAT%\bin\catalina.bat" run
pause
