package ast;

public class JsonNull extends JsonNode {
    @Override
    public String toXml(String tagName, int indentLevel) {
        String indent = getIndent(indentLevel);
        String tag = escapeXml(tagName);
        if (tagName != null) {
            return indent + "<" + tag + "/>\n";
        } else {
            return "";
        }
    }

    @Override
    public String printAst(int depth) {
        return "NULL\n";
    }
}
