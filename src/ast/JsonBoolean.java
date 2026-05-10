package ast;

public class JsonBoolean extends JsonNode {
    private boolean value;

    public JsonBoolean(boolean value) {
        this.value = value;
    }

    @Override
    public String toXml(String tagName, int indentLevel) {
        String indent = getIndent(indentLevel);
        String tag = escapeXml(tagName);
        if (tagName != null) {
            return indent + "<" + tag + ">" + (value ? "true" : "false") + "</" + tag + ">\n";
        } else {
            return value ? "true" : "false";
        }
    }

    @Override
    public String printAst(int depth) {
        return "BOOLEAN(" + (value ? "true" : "false") + ")\n";
    }
}
