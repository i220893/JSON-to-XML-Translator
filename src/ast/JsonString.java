package ast;

public class JsonString extends JsonNode {
    private String value;

    public JsonString(String value) {
        this.value = value;
    }

    @Override
    public String toXml(String tagName, int indentLevel) {
        String indent = getIndent(indentLevel);
        String tag = escapeXml(tagName);
        if (tagName != null) {
            return indent + "<" + tag + ">" + escapeXml(value) + "</" + tag + ">\n";
        } else {
            return escapeXml(value);
        }
    }

    @Override
    public String printAst(int depth) {
        return "STRING(\"" + value + "\")\n";
    }
}
