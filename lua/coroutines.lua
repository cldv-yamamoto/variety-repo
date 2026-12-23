local function range(n)
  return coroutine.wrap(function()
    for i = 1, n do coroutine.yield(i) end
  end)
end

for i in range(5) do
  io.write(i * i, " ")
end
print()
