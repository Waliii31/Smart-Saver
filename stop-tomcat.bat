@echo off
set "TOMCAT=%~dp0apache-tomcat-9.0.117"
if not defined JAVA_HOME set "JAVA_HOME=C:\Program Files\Java\jdk-25.0.2"
set "CATALINA_HOME=%TOMCAT%"
set "CATALINA_BASE=%TOMCAT%"
call "%TOMCAT%\bin\shutdown.bat"
