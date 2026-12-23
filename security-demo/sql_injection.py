# ⚠ DEMO ONLY: 意図的に脆弱なコードです。本番では使用しないでください。
# 脆弱性: SQL インジェクション (CWE-89)
import sqlite3


def find_user(username: str):
    conn = sqlite3.connect("app.db")
    query = "SELECT * FROM users WHERE name = '" + username + "'"
    return conn.execute(query).fetchall()


# 安全な例: conn.execute("SELECT * FROM users WHERE name = ?", (username,))
if __name__ == "__main__":
    print(find_user("' OR '1'='1"))
