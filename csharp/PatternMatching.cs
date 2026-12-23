static string Describe(object o) => o switch
{
    null => "null",
    int n when n < 0 => "負の整数",
    int n => $"整数 {n}",
    string { Length: 0 } => "空文字",
    string s => $"文字列 \"{s}\"",
    (int x, int y) => $"座標 ({x}, {y})",
    IEnumerable<int> xs => $"数列 [{string.Join(",", xs)}]",
    _ => o.GetType().Name,
};

foreach (var o in new object?[] { 5, -3, "", "hi", (1, 2), new[] { 1, 2, 3 }, 3.14, null })
    Console.WriteLine(Describe(o!));
