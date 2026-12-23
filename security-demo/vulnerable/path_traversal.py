# ⚠ DEMO ONLY: 意図的に脆弱なコードです。
# 脆弱性: パストラバーサル (CWE-22)
from flask import Flask, request

app = Flask(__name__)


@app.get("/download")
def download():
    name = request.args["file"]
    with open("/srv/files/" + name, "rb") as f:  # ../../etc/passwd が通る
        return f.read()


# 安全な例: os.path.realpath で基準ディレクトリ配下か検証する
