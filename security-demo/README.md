# security-demo

Microsoft Defender / GitHub Advanced Security のデモ用データです。**すべて意図的なダミー**で、実在の資格情報は含みません。

| ファイル | 種別 | 内容 |
|---|---|---|
| `sql_injection.py` | 脆弱性 | SQL インジェクション (CWE-89) |
| `command_injection.js` | 脆弱性 | OS コマンドインジェクション (CWE-78) |
| `aws_config.env` | 資格情報 | AWS ドキュメント記載の無効なサンプルキー |
| `db_config.yml` | 資格情報 | ダミーの接続文字列と GitHub トークン形式の文字列 |

追加分は次のサブディレクトリにあります。

- `vulnerable/` — 意図的に脆弱なコード 12 件(XSS、パストラバーサル、安全でない逆シリアル化、弱いハッシュ、ハードコード鍵、SSRF、XXE、オープンリダイレクト、eval/include、TLS 検証無効化、バッファオーバーフロー、予測可能な乱数)
- `credentials/` — ダミー資格情報 12 件(Azure、GCP、Slack、Stripe 形式、JWT、秘密鍵、Docker、npm、Terraform、DB 接続、SendGrid、Twilio、OAuth)
