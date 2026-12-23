# ⚠ DEMO ONLY: 意図的に脆弱なコードです。
# 脆弱性: 予測可能な乱数でトークン生成 (CWE-338) / コマンドインジェクション (CWE-78)

def reset_token
  srand(Time.now.to_i)
  Array.new(16) { rand(36).to_s(36) }.join
end

def archive(filename)
  `tar -czf backup.tgz #{filename}`
end

# 安全な例: SecureRandom.hex(16)、Open3.capture2("tar", "-czf", ..., filename)
puts reset_token
