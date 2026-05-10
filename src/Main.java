import java.io.FileReader;
import java.io.InputStreamReader;
import java.io.Reader;
import lexer.Scanner;
import parser.Parser;
import ast.JsonNode;
import java_cup.runtime.Symbol;

public class Main {
    public static void main(String[] args) {
        try {
            Reader reader = null;
            if (args.length > 0) {
                reader = new FileReader(args[0]);
            } else {
                reader = new InputStreamReader(System.in);
            }
            
            Scanner scanner = new Scanner(reader);
            Parser parser = new Parser(scanner);
            Symbol parseResult = parser.parse();
            
            JsonNode root = (JsonNode) parseResult.value;
            
            if (root != null) {
                // AST Printing (Bonus Feature)
                System.out.println("<!--");
                System.out.println("AST Structure:");
                System.out.print(root.printAst(0));
                System.out.println("-->");

                // XML Generation
                System.out.println("<root>");
                String content = root.toXml(null, 1);
                if (content != null && !content.isEmpty()) {
                    System.out.print(content);
                }
                System.out.println("</root>");
            }
        } catch (Exception e) {
            // Error handling is managed by Parser/Scanner which call System.exit(1)
            // This catch block is for unhandled exceptions
            System.err.println("Error: " + e.getMessage());
            System.exit(1);
        }
    }
}
