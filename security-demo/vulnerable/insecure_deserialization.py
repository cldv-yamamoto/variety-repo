# ⚠ DEMO ONLY: 意図的に脆弱なコードです。
# 脆弱性: 信頼できないデータの逆シリアル化 (CWE-502)
import base64
import pickle

import yaml


def load_session(cookie: str):
    return pickle.loads(base64.b64decode(cookie))


def load_config(text: str):
    return yaml.load(text, Loader=yaml.Loader)  # 任意オブジェクトを生成できる


# 安全な例: json.loads / yaml.safe_load を使う
