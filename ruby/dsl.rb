class HTMLBuilder
  def initialize = (@out = []; @depth = 0)

  def method_missing(tag, content = nil, &block)
    pad = "  " * @depth
    if block
      @out << "#{pad}<#{tag}>"
      @depth += 1
      instance_eval(&block)
      @depth -= 1
      @out << "#{pad}</#{tag}>"
    else
      @out << "#{pad}<#{tag}>#{content}</#{tag}>"
    end
  end

  def respond_to_missing?(*) = true
  def to_s = @out.join("\n")
end

b = HTMLBuilder.new
b.ul { li "Ruby"; li "は"; li "楽しい" }
puts b
