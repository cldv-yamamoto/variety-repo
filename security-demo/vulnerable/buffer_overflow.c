// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: バッファオーバーフロー (CWE-120) / フォーマット文字列 (CWE-134)
#include <stdio.h>
#include <string.h>

int main(int argc, char **argv) {
    char name[16];
    if (argc < 2) return 1;
    strcpy(name, argv[1]); // 境界チェックなし
    printf(argv[1]);       // ユーザー入力をそのままフォーマット文字列に
    printf("\nHello, %s\n", name);
    return 0;
}

// 安全な例: snprintf / strncpy、printf("%s", ...)
