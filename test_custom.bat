@echo off
if not exist output mkdir output

echo --- Running Custom1_DeepNesting.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main Custom_TestCases/Custom1_DeepNesting.json > output\Custom1_DeepNesting.xml
type output\Custom1_DeepNesting.xml
echo.

echo --- Running Custom2_BonusFeatures.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main Custom_TestCases/Custom2_BonusFeatures.json > output\Custom2_BonusFeatures.xml
type output\Custom2_BonusFeatures.xml
echo.

echo --- Running Custom3_MixedArrays.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main Custom_TestCases/Custom3_MixedArrays.json > output\Custom3_MixedArrays.xml
type output\Custom3_MixedArrays.xml
echo.

echo --- Running Custom4_EdgeCases.json ---
java -cp "lib/java-cup-11b-runtime.jar;src" Main Custom_TestCases/Custom4_EdgeCases.json > output\Custom4_EdgeCases.xml
type output\Custom4_EdgeCases.xml
echo.

echo All custom tests processed and saved to the 'output' folder.
pause
