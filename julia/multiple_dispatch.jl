abstract type Shape end
struct Circle <: Shape; r::Float64; end
struct Rect <: Shape; w::Float64; h::Float64; end

area(c::Circle) = π * c.r^2
area(r::Rect) = r.w * r.h
describe(s::Shape) = "$(nameof(typeof(s))): $(round(area(s); digits = 2))"

foreach(s -> println(describe(s)), [Circle(1.5), Rect(3, 4)])
