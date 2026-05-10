package ast;

import java.util.LinkedHashMap;
import java.util.Map;

public class JsonObject extends JsonNode {
    private LinkedHashMap<String, JsonNode> members;

    public JsonObject() {
        this.members = new LinkedHashMap<>();
    }

    public JsonObject(LinkedHashMap<String, JsonNode> members) {
        this.members = members;
    }

    @Override
    public String toXml(String tagName, int indentLevel) {
        String indent = getIndent(indentLevel);
        String tag = escapeXml(tagName);
        if (members.isEmpty()) {
            return indent + "<" + tag + "/>\n";
        }

        StringBuilder sb = new StringBuilder();
        if (tagName != null) sb.append(indent).append("<").append(tag).append(">\n");
        int childIndent = tagName != null ? indentLevel + 1 : indentLevel;

        for (Map.Entry<String, JsonNode> entry : members.entrySet()) {
            sb.append(entry.getValue().toXml(entry.getKey(), childIndent));
        }

        if (tagName != null) sb.append(indent).append("</").append(tag).append(">\n");
        return sb.toString();
    }

    @Override
    public String printAst(int depth) {
        String indent = getIndent(depth);
        StringBuilder sb = new StringBuilder();
        sb.append("OBJECT\n");
        for (Map.Entry<String, JsonNode> entry : members.entrySet()) {
            sb.append(indent).append("  KEY: \"").append(entry.getKey()).append("\"\n");
            sb.append(indent).append("  VALUE: ").append(entry.getValue().printAst(depth + 2));
        }
        return sb.toString();
    }
}
