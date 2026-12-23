var people = new[]
{
    new Person("Aiko", 28, "Tokyo"),
    new Person("Ben", 35, "Osaka"),
    new Person("Chie", 41, "Tokyo"),
    new Person("Daichi", 23, "Kyoto"),
};

var byCity = people
    .GroupBy(p => p.City)
    .Select(g => new { City = g.Key, Count = g.Count(), AvgAge = g.Average(p => p.Age) })
    .OrderByDescending(x => x.Count);

foreach (var x in byCity)
    Console.WriteLine($"{x.City,-6} {x.Count}人 平均 {x.AvgAge:F1} 歳");

record Person(string Name, int Age, string City);
