package lexer;

import java_cup.runtime.Symbol;
import parser.sym;

%%

%class Scanner
%public
%unicode
%cup
%line
%column

%{
  private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
  }
  private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
  }
  
  private String decodeString(String s) {
      StringBuilder sb = new StringBuilder();
      for (int i = 1; i < s.length() - 1; i++) { // Skip outer quotes
          char c = s.charAt(i);
          if (c == '\\') {
              i++;
              char next = s.charAt(i);
              switch (next) {
                  case '\"': sb.append('\"'); break;
                  case '\\': sb.append('\\'); break;
                  case '/': sb.append('/'); break;
                  case 'b': sb.append('\b'); break;
                  case 'f': sb.append('\f'); break;
                  case 'n': sb.append('\n'); break;
                  case 'r': sb.append('\r'); break;
                  case 't': sb.append('\t'); break;
                  case 'u':
                      String hex = s.substring(i + 1, i + 5);
                      sb.append((char) Integer.parseInt(hex, 16));
                      i += 4;
                      break;
                  default: sb.append(next);
              }
          } else {
              sb.append(c);
          }
      }
      return sb.toString();
  }
%}

WhiteSpace = [ \t\r\n]+
StringCharacter = [^\r\n\"\\]
EscapeSequence = \\[btnfr\"'\\/] | \\u[0-9a-fA-F]{4}
StringLiteral = \" ({StringCharacter} | {EscapeSequence})* \"

Digit = [0-9]
NonZeroDigit = [1-9]
IntegerPart = 0 | (-? {NonZeroDigit} {Digit}*) | (-? 0)
FractionPart = \. {Digit}+
ExponentPart = [eE] [+-]? {Digit}+
NumberLiteral = {IntegerPart} {FractionPart}? {ExponentPart}?

%%

<YYINITIAL> {
  "{"     { return symbol(sym.LBRACE); }
  "}"     { return symbol(sym.RBRACE); }
  "["     { return symbol(sym.LBRACK); }
  "]"     { return symbol(sym.RBRACK); }
  ":"     { return symbol(sym.COLON); }
  ","     { return symbol(sym.COMMA); }

  "true"  { return symbol(sym.TRUE); }
  "false" { return symbol(sym.FALSE); }
  "null"  { return symbol(sym.NULL); }

  {StringLiteral} { return symbol(sym.STRING_LITERAL, decodeString(yytext())); }
  
  {NumberLiteral} { return symbol(sym.NUMBER_LITERAL, yytext()); }

  {WhiteSpace} { /* ignore */ }
}

[^] { 
  System.err.println("Error: unexpected token '" + yytext() + "' at line " + (yyline + 1) + ", column " + (yycolumn + 1)); 
  System.exit(1); 
}
