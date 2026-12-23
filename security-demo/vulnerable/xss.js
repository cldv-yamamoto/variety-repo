// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: 反射型クロスサイトスクリプティング (CWE-79)
const express = require("express");
const app = express();

app.get("/search", (req, res) => {
  res.send("<h1>検索結果: " + req.query.q + "</h1>");
});

// 安全な例: 出力をエスケープする(テンプレートエンジンの自動エスケープを使う)
app.listen(3001);
