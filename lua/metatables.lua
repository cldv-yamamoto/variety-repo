local Vec = {}
Vec.__index = Vec

function Vec.new(x, y) return setmetatable({ x = x, y = y }, Vec) end
Vec.__add = function(a, b) return Vec.new(a.x + b.x, a.y + b.y) end
Vec.__tostring = function(v) return string.format("(%g, %g)", v.x, v.y) end
function Vec:length() return math.sqrt(self.x ^ 2 + self.y ^ 2) end

local a, b = Vec.new(3, 4), Vec.new(1, 2)
print(tostring(a + b), a:length())
