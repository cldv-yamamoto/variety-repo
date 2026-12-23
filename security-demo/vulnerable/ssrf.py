# ⚠ DEMO ONLY: 意図的に脆弱なコードです。
# 脆弱性: サーバーサイドリクエストフォージェリ (CWE-918)
import requests
from flask import Flask, request

app = Flask(__name__)


@app.get("/fetch")
def fetch():
    url = request.args["url"]  # http://169.254.169.254/ などに到達できる
    return requests.get(url, timeout=5).text


# 安全な例: 許可リストで宛先を制限し、内部アドレスを拒否する
