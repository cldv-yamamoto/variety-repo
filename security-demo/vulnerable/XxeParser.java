// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: XML 外部エンティティ参照 (XXE, CWE-611)
import java.io.StringReader;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Document;
import org.xml.sax.InputSource;

public class XxeParser {
    static Document parse(String xml) throws Exception {
        DocumentBuilderFactory f = DocumentBuilderFactory.newInstance();
        DocumentBuilder b = f.newDocumentBuilder(); // 外部エンティティが有効のまま
        return b.parse(new InputSource(new StringReader(xml)));
    }
    // 安全な例: f.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
}
