// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: 弱いハッシュ/暗号アルゴリズムの使用 (CWE-327)
import java.security.MessageDigest;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

public class WeakHash {
    static byte[] hashPassword(String password) throws Exception {
        return MessageDigest.getInstance("MD5").digest(password.getBytes());
    }

    static byte[] encrypt(byte[] data) throws Exception {
        Cipher c = Cipher.getInstance("DES/ECB/PKCS5Padding");
        c.init(Cipher.ENCRYPT_MODE, new SecretKeySpec("12345678".getBytes(), "DES"));
        return c.doFinal(data);
    }
    // 安全な例: bcrypt / Argon2、AES-GCM
}
