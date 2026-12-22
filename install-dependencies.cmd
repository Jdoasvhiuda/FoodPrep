@echo off
setlocal

cd /d "%~dp0"
if not exist pom.xml (
  echo ERROR: Could not find pom.xml in "%~dp0".
  exit /b 1
)
if not exist mvnw.cmd (
  echo ERROR: Could not find the Maven wrapper in "%~dp0".
  exit /b 1
)

echo Downloading Gather project dependencies...
call mvnw.cmd -B dependency:go-offline
if errorlevel 1 (
  echo ERROR: Dependency installation failed.
  exit /b 1
)

echo Dependencies are ready. Start Gather with mvnw.cmd spring-boot:run.
exit /b 0
