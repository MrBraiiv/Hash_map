require "pry-byebug"
class HashMap
  attr_accessor :load_factor, :capacity, :current_capacity, :buckets

  def initialize
    @load_factor = 0.75
    @capacity = 16
    @current_capacity = 0
    @buckets = Array.new(capacity)
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char do |char|
      hash_code = hash_code * prime_number + hash_code + char.ord
    end

    hash_code
  end

  def increase_capacity?
    if current_capacity >= capacity * load_factor
      binding.pry
      @capacity *= 2
      new_buckets = Array.new(capacity)
      buckets.each_with_index do |value, index|
        hash_code = index * capacity / 2
        bucket_num = hash_code % capacity
        new_buckets[bucket_num] = value
      end
     @buckets = new_buckets
    end
  end

  def set(key, value)
    @current_capacity += 1
    increase_capacity?
    bucket_num = hash(key) % capacity
    @buckets[bucket_num] = value
  end
end
