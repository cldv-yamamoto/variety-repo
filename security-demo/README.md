# security-demo

Microsoft Defender / GitHub Advanced Security のデモ用データです。**すべて意図的なダミー**で、実在の資格情報は含みません。

| ファイル | 種別 | 内容 |
|---|---|---|
| `sql_injection.py` | 脆弱性 | SQL インジェクション (CWE-89) |
| `command_injection.js` | 脆弱性 | OS コマンドインジェクション (CWE-78) |
| `aws_config.env` | 資格情報 | AWS ドキュメント記載の無効なサンプルキー |
| `db_config.yml` | 資格情報 | ダミーの接続文字列と GitHub トークン形式の文字列 |
