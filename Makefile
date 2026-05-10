JC = javac
JFLAGS = -cp "lib/java-cup-11b-runtime.jar;src"
JCRUN = java -cp "lib/java-cup-11b-runtime.jar;src"

all: clean generate compile

generate:
	java -cp lib/java-cup-11b.jar java_cup.Main -destdir src/parser -parser Parser -symbols sym src/parser/parser.cup
	java -cp "lib/jflex-1.9.1.jar;lib/java-cup-11b-runtime.jar" jflex.Main -d src/lexer src/lexer/scanner.jflex

compile:
	$(JC) $(JFLAGS) src/Main.java src/parser/Parser.java src/parser/sym.java src/lexer/Scanner.java src/ast/*.java

run:
	$(JCRUN) Main

test:
	$(JCRUN) Main CC_A4_TestCases/T1.json
	$(JCRUN) Main CC_A4_TestCases/T2.json
	$(JCRUN) Main CC_A4_TestCases/T3.json
	$(JCRUN) Main CC_A4_TestCases/T4.json
	$(JCRUN) Main CC_A4_TestCases/T5.json
	$(JCRUN) Main CC_A4_TestCases/T6.json
	$(JCRUN) Main CC_A4_TestCases/T7.json
	$(JCRUN) Main CC_A4_TestCases/T8.json
	$(JCRUN) Main CC_A4_TestCases/T9.json

clean:
	del /S /Q src\*.class 2>nul
	del /Q src\lexer\Scanner.java 2>nul
	del /Q src\parser\Parser.java 2>nul
	del /Q src\parser\sym.java 2>nul
