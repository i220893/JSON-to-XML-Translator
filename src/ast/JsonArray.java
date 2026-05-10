package ast;

import java.util.ArrayList;
import java.util.List;

public class JsonArray extends JsonNode {
    private List<JsonNode> elements;

    public JsonArray() {
        this.elements = new ArrayList<>();
    }

    public JsonArray(List<JsonNode> elements) {
        this.elements = elements;
    }

    @Override
    public String toXml(String tagName, int indentLevel) {
        String indent = getIndent(indentLevel);
        String tag = escapeXml(tagName);

        if (elements.isEmpty()) {
            return indent + "<" + tag + "/>\n";
        }

        StringBuilder sb = new StringBuilder();
        if (tagName != null) sb.append(indent).append("<").append(tag).append(">\n");
        int childIndent = tagName != null ? indentLevel + 1 : indentLevel;

        for (JsonNode element : elements) {
            sb.append(element.toXml("item", childIndent));
        }

        if (tagName != null) sb.append(indent).append("</").append(tag).append(">\n");
        return sb.toString();
    }

    @Override
    public String printAst(int depth) {
        String indent = getIndent(depth);
        StringBuilder sb = new StringBuilder();
        sb.append("ARRAY\n");
        for (int i = 0; i < elements.size(); i++) {
            sb.append(indent).append("  ITEM[").append(i).append("]: ").append(elements.get(i).printAst(depth + 2));
        }
        return sb.toString();
    }
}
