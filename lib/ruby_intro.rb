# When done, submit this entire file to the autograder.

# Part 1

def sum(arr)
  # YOUR CODE HERE
  total = 0
  arr.each do |number|
    total += number
  end
  total
end

def max_2_sum(arr)
  # YOUR CODE HERE
  arr.sort!
  sum(arr.last(2))
end

def sum_to_n?(arr, n)
  # YOUR CODE HERE
  arr.each_with_index do |number1, index1|
    arr.each_with_index do |number2, index2|
      if number1 + number2 == n && index1 != index2
        return true
      end
    end
  end
  false
end

# Part 2

def hello(name)
  # YOUR CODE HERE
  'Hello, ' + name
end

def starts_with_consonant?(s)
  # YOUR CODE HERE
  if s.empty? or !s[0].match?(/[a-z]/i) or s[0].match?(/[aeiou]/i)
    return false
  end
  true
end

def binary_multiple_of_4?(s)
  # YOUR CODE HERE
  if !s.empty? and !s.match?(/[a-z]/i) and s.to_i(2) % 4 == 0 
    return true
  end
  false
end

# Part 3

class BookInStock
  # YOUR CODE HERE
  attr_accessor :isbn, :price

  def initialize(isbn, price)
    if isbn.empty? or price <= 0
      raise ArgumentError
    end
    @isbn = isbn
    @price = price
  end

  def price_as_string
    '$' + format('%.2f', @price)
  end
end
