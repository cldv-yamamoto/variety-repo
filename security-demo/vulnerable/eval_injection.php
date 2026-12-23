<?php
// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: コードインジェクション (CWE-95) / ファイルインクルード (CWE-98)

$expr = $_GET['expr'] ?? '1+1';
echo eval("return $expr;");

$page = $_GET['page'] ?? 'home';
include $page . '.php';

// 安全な例: eval を使わない、include 先を許可リストで制限する
