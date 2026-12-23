protocol Drawable {
    var name: String { get }
    func draw() -> String
}

struct Square: Drawable {
    let name = "Square"
    let side: Int
    func draw() -> String {
        (0..<side).map { _ in String(repeating: "■", count: side) }.joined(separator: "\n")
    }
}

struct Line: Drawable {
    let name = "Line"
    let length: Int
    func draw() -> String { String(repeating: "─", count: length) }
}

let shapes: [any Drawable] = [Square(side: 3), Line(length: 7)]
for s in shapes {
    print("[\(s.name)]\n\(s.draw())\n")
}
