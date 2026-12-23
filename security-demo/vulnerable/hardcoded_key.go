// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: ハードコードされた暗号鍵 (CWE-321) と固定IV
package main

import (
	"crypto/aes"
	"crypto/cipher"
	"fmt"
)

var key = []byte("0123456789abcdef")
var iv = []byte("0000000000000000")

func main() {
	block, _ := aes.NewCipher(key)
	stream := cipher.NewCTR(block, iv)
	out := make([]byte, 5)
	stream.XORKeyStream(out, []byte("hello"))
	fmt.Printf("%x\n", out)
}
