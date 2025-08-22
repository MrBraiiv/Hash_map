require_relative "lib/hash_map"

test = HashMap.new
test.set("apple", "red")
test.set("banana", "yellow")
test.set("carrot", "orange")
test.set("dog", "brown")
test.set("elephant", "gray")
test.set("frog", "green")
test.set("grape", "purple")
test.set("hat", "black")
test.set("ice cream", "white")
test.set("jacket", "blue")
test.set("kite", "pink")
test.set("lion", "golden")
puts test.length
puts test.capacity
test.set("Hello", "Neighbor")
puts test.length
puts test.capacity
puts test.has?("Hello")
puts test.get("hat")
test.remove("Hello")
puts test.has?("Hello")
