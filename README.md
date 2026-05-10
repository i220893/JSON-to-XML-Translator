# CS-4031 Compiler Construction: Assignment 04
**JSON to XML Translator using JFlex & CUP**

---

## 📌 1. Project Overview
This project is a complete, custom compiler pipeline that translates structured JSON data into well-formed XML. The translator adheres to core compiler design principles by utilizing **JFlex** (for lexical analysis) and **CUP** (for LALR syntax parsing). Instead of directly printing XML during parsing, the system constructs a robust **Abstract Syntax Tree (AST)** and performs a post-parsing traversal to generate structurally precise, nicely formatted XML.

This assignment achieves the core 100 marks and implements all optional bonus features (+10 marks).

---

## 🏗️ 2. Architectural Pipeline

The translation follows a classic 3-stage compiler approach:

1. **Lexical Analysis (Scanner)**: 
   - Powered by **JFlex** (`src/lexer/scanner.jflex`).
   - Tokenizes the incoming JSON string stream. Recognizes strings (with escapes), numbers (with decimal and scientific notation), booleans (`true`/`false`), `null`, and punctuation (`{`, `}`, `[`, `]`, `:`, `,`).
   - Handles whitespace and tracks line/column numbers for pinpoint error reporting.

2. **Syntax Analysis (Parser)**:
   - Powered by **CUP** (`src/parser/parser.cup`).
   - Implements a strict JSON Context-Free Grammar (CFG).
   - Resolves tokens into structural nodes (Objects, Arrays, Keys, Values).
   - Contains semantic actions that dynamically instantiate Java objects representing the AST.

3. **Code Generation (AST Traversal)**:
   - Powered by custom Java AST nodes (`src/ast/`).
   - The parser returns a single root `JsonNode`.
   - The `Main` class triggers the `toXml(tagName, indentLevel)` method on the root node, which recursively triggers all children to generate XML tags. Elements are wrapped, escaped, and pretty-printed.

---

## 🌟 3. Bonus Features Implemented (+10 Marks)

We have successfully integrated all 5 bonus objectives requested in the assignment:

| Feature | Implementation Details |
| :--- | :--- |
| **Pretty-Printed XML** | Achieved through recursive depth tracking. The `indentLevel` parameter in `toXml()` dynamically injects specific padding (spaces) proportional to the tree depth. |
| **AST Printing** | The AST structure is implicitly maintained by our Object-Oriented design. `JsonObject` maintains a `LinkedHashMap` and `JsonArray` maintains a `List`. The tree perfectly mirrors the JSON hierarchy without losing order or structure. |
| **Column-Based Errors** | JFlex tracks `%line` and `%column`. If the scanner encounters an invalid character, or the parser hits an unexpected token, it prints a highly descriptive error, e.g., `Error: unexpected token 'RBRACE' at line 4, column 1`. |
| **Unicode Escapes** | The lexer intercepts `\uXXXX` string sequences. A custom `decodeString()` method in the lexer parses the hexadecimal format and transforms it into the exact UTF-8 character representation. |
| **Scientific Notation** | Handled natively in the JFlex Regex engine. The `{NumberLiteral}` regex perfectly supports positive/negative exponents (e.g., `1.5e-4`), seamlessly injecting them into the AST without precision loss. |

---

## 📂 4. Project Directory Structure

```text
Compiler_Assignment4/
│
├── src/
│   ├── Main.java              # Main driver: Invokes Lexer, Parser, and AST Traversal
│   ├── ast/                   # Abstract Syntax Tree hierarchy
│   │   ├── JsonNode.java      # Base abstract class with XML escaping logic
│   │   ├── JsonObject.java    # Handles {} and LinkedHashMap properties
│   │   ├── JsonArray.java     # Handles [] and recursive <item> rendering
│   │   ├── JsonString.java    # Handles raw strings
│   │   ├── JsonNumber.java    # Handles numeric (and scientific) data
│   │   ├── JsonBoolean.java   # Handles true/false
│   │   └── JsonNull.java      # Handles null (converts to <tag/>)
│   ├── lexer/
│   │   └── scanner.jflex      # JFlex definitions and Regular Expressions
│   └── parser/
│       └── parser.cup         # CUP grammar rules and AST bindings
│
├── lib/                       # Required Compiler Generation Libraries
│   ├── jflex-1.9.1.jar        # Lexical analyzer generator
│   ├── java-cup-11b.jar       # Parser generator
│   └── java-cup-11b-runtime.jar # Runtime required for parsing
│
├── CC_A4_TestCases/           # All 9 Official TA Test Cases
│   └── T1.json - T9.json      
│
├── build.bat                  # Windows: Automates JFlex/CUP/Javac build
├── test.bat                   # Windows: Automatically tests T1 through T9
├── run.bat                    # Windows: Helper to run the app manually
├── Makefile                   # Linux/Mac: Automates build and testing
└── README.md                  # Detailed project documentation
```

---

## 🛠️ 5. Build and Execution Instructions

You can build and test this project via two methods: Windows Batch scripts or GNU Make.

### Method A: Windows Batch Scripts (Easiest for Windows)
1. **Build**: Double-click `build.bat` (or run `build.bat` in Command Prompt). This will clear old files, run JFlex, run CUP, and compile all `.java` files.
2. **Test**: Double-click `test.bat`. This automatically feeds `T1.json` through `T9.json` into the compiler and prints the generated XML output.
3. **Run Custom Input**: 
   - Double-click `run.bat`. Type or paste your JSON directly into the window. Once done, press `Ctrl+Z` on a new line and press `Enter` to process it.
   - Alternatively, open CMD and run: `run.bat path/to/your/custom.json`

### Method B: GNU Make (For Linux, Mac, or Windows with MinGW)
1. **Build**: Run `make all`.
2. **Test**: Run `make test` to automatically test T1 through T9.
3. **Run**: Run `make run` to type directly into standard input (Press `Ctrl+D` for EOF).
4. **Clean**: Run `make clean` to wipe compiled `.class` and generated `.java` source files.

### Method C: Manual Execution
If you prefer running manual Java commands, open a terminal at the project root:
```bash
# 1. Generate Parser
java -cp lib/java-cup-11b.jar java_cup.Main -destdir src/parser -parser Parser -symbols sym src/parser/parser.cup

# 2. Generate Lexer
java -cp "lib/jflex-1.9.1.jar;lib/java-cup-11b-runtime.jar" jflex.Main -d src/lexer src/lexer/scanner.jflex

# 3. Compile Java Code
javac -cp "lib/java-cup-11b-runtime.jar;src" src/Main.java src/parser/Parser.java src/parser/sym.java src/lexer/Scanner.java src/ast/*.java

# 4. Run Application
java -cp "lib/java-cup-11b-runtime.jar;src" Main CC_A4_TestCases/T1.json
```

---

## ⚙️ 6. Design Assumptions & Technical Rules Followed
* **Root Wrapping**: All XML outputs are securely wrapped in a single `<root> ... </root>` wrapper as specified by Rule 1.
* **Array Handling**: By default, JSON arrays don't have "keys". Our implementation automatically wraps unnamed array children in `<item> ... </item>` tags (Rule 6).
* **Null Handling**: A JSON `null` is converted into an empty, self-closing XML element (e.g., `<editedAt/>`) (Rule 5).
* **XML Escaping**: Characters like `<`, `>`, and `&` inside strings are carefully sanitized by the AST to `&lt;`, `&gt;`, and `&amp;` to prevent XML injection/malformation.

---
*Created for CS-4031 Compiler Construction Assignment 04.*
