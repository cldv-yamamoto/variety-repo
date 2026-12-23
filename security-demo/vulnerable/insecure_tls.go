// ⚠ DEMO ONLY: 意図的に脆弱なコードです。
// 脆弱性: TLS 証明書検証の無効化 (CWE-295)
package main

import (
	"crypto/tls"
	"fmt"
	"io"
	"net/http"
)

func main() {
	client := &http.Client{
		Transport: &http.Transport{
			TLSClientConfig: &tls.Config{InsecureSkipVerify: true},
		},
	}
	resp, err := client.Get("https://example.com")
	if err != nil {
		panic(err)
	}
	defer resp.Body.Close()
	body, _ := io.ReadAll(resp.Body)
	fmt.Println(len(body))
}
