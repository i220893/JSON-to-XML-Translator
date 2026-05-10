@echo off
if not exist output mkdir output

echo --- Running T1.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T1.json > output\T1.xml
type output\T1.xml
echo.

echo --- Running T2.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T2.json > output\T2.xml
type output\T2.xml
echo.

echo --- Running T3.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T3.json > output\T3.xml
type output\T3.xml
echo.

echo --- Running T4.json (Should throw syntax error) ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T4.json > output\T4_error.txt 2>&1
type output\T4_error.txt
echo.

echo --- Running T5.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T5.json > output\T5.xml
type output\T5.xml
echo.

echo --- Running T6.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T6.json > output\T6.xml
type output\T6.xml
echo.

echo --- Running T7.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T7.json > output\T7.xml
type output\T7.xml
echo.

echo --- Running T8.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T8.json > output\T8.xml
type output\T8.xml
echo.

echo --- Running T9.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T9.json > output\T9.xml
type output\T9.xml
echo.

echo All tests processed and saved to the 'output' folder.
pause
