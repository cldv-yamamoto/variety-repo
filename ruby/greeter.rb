module Greetable
  def greet = "#{salutation}, #{name}!"
end

class Person
  include Greetable
  attr_reader :name

  def initialize(name, lang) = (@name, @lang = name, lang)

  def salutation
    { en: "Hello", ja: "こんにちは", fr: "Bonjour", es: "Hola" }.fetch(@lang, "Hi")
  end
end

[["Alice", :en], ["莉子", :ja], ["Chloé", :fr], ["Diego", :es]].each do |n, l|
  puts Person.new(n, l).greet
end
