@echo off
echo Cleaning old files...
del /S /Q src\*.class 2>nul
del /Q src\lexer\Scanner.java 2>nul
del /Q src\parser\Parser.java 2>nul
del /Q src\parser\sym.java 2>nul

echo.
echo Generating Parser with CUP...
java -cp lib/java-cup-11b.jar java_cup.Main -destdir src/parser -parser Parser -symbols sym src/parser/parser.cup

echo.
echo Generating Lexer with JFlex...
java -cp "lib/jflex-1.9.1.jar;lib/java-cup-11b-runtime.jar" jflex.Main -d src/lexer src/lexer/scanner.jflex

echo.
echo Compiling Java code...
javac -cp "lib/java-cup-11b-runtime.jar;src" src/Main.java src/parser/Parser.java src/parser/sym.java src/lexer/Scanner.java src/ast/*.java

echo.
echo Build complete! You can now run "test.bat" to verify.
pause
