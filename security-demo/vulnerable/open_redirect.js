// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: オープンリダイレクト (CWE-601)
const express = require("express");
const app = express();

app.get("/login/callback", (req, res) => {
  res.redirect(req.query.next); // https://evil.example.invalid へ誘導できる
});

// 安全な例: 相対パスのみ許可する、または許可リストで検証する
app.listen(3002);
