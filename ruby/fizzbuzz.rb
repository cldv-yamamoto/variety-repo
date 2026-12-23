(1..30).each do |n|
  puts case
       when (n % 15).zero? then "FizzBuzz"
       when (n % 3).zero?  then "Fizz"
       when (n % 5).zero?  then "Buzz"
       else n
       end
end
