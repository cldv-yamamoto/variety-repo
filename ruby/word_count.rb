text = <<~TEXT
  the quick brown fox jumps over the lazy dog
  the dog barks and the fox runs away
TEXT

freq = text.split.tally.sort_by { |w, c| [-c, w] }
freq.first(5).each { |w, c| puts "#{w.ljust(6)} #{'■' * c} #{c}" }
