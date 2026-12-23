// ⚠ DEMO ONLY: 意図的に脆弱なコードです。本番では使用しないでください。
// 脆弱性: OS コマンドインジェクション (CWE-78)
const { exec } = require("child_process");
const express = require("express");
const app = express();

app.get("/ping", (req, res) => {
  exec("ping -c 1 " + req.query.host, (err, stdout) => {
    res.send(stdout);
  });
});

// 安全な例: execFile("ping", ["-c", "1", host]) + ホスト名の検証
app.listen(3000);
