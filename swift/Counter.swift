actor Counter {
    private var value = 0
    func increment() -> Int {
        value += 1
        return value
    }
}

enum Weather: String, CaseIterable {
    case sunny = "☀️", cloudy = "☁️", rainy = "🌧️"
}

let counter = Counter()
for w in Weather.allCases {
    let n = await counter.increment()
    print("\(n): \(w.rawValue) \(w)")
}
