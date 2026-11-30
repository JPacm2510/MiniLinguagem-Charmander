@echo off
setlocal

if not defined JAVA_HOME if exist "C:\Program Files\java\jdk-26_windows-x64_bin\jdk-26.0.2\bin\javac.exe" set "JAVA_HOME=C:\Program Files\java\jdk-26_windows-x64_bin\jdk-26.0.2"
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\javac.exe" set "PATH=%JAVA_HOME%\bin;%PATH%"
where javac >nul 2>nul
if errorlevel 1 (
    echo JDK nao encontrado. Instale um JDK ou configure JAVA_HOME.
    exit /b 1
)

call cleanup.bat
if errorlevel 1 exit /b 1

set "flex=lib\jflex-full-1.9.1.jar"
set "cup=lib\java-cup-11b.jar"
set "libs=.;lib\java-cup-11b.jar;lib\java-cup-11b-runtime.jar"

java -jar %flex% calc.flex
if errorlevel 1 exit /b 1
java -jar %cup% -parser parser -symbols sym calc.cup
if errorlevel 1 exit /b 1
javac -cp "%libs%" *.java
if errorlevel 1 exit /b 1
java -cp "%libs%" Main %*

