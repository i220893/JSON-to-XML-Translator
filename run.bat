@echo off
if "%~1"=="" goto no_args

java -cp "lib/java-cup-11b-runtime.jar;src" Main "%~1"
goto end

:no_args
echo Enter your JSON input below (Press Ctrl+Z and then Enter to finish):
java -cp "lib/java-cup-11b-runtime.jar;src" Main

:end
pause
