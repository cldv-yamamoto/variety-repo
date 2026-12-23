var tasks = Enumerable.Range(1, 5).Select(async i =>
{
    await Task.Delay(Random.Shared.Next(50, 300));
    return $"job {i} 完了";
});

foreach (var done in await Task.WhenAll(tasks))
    Console.WriteLine(done);
