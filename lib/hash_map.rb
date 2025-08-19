require "pry-byebug"
require_relative "integer"
require_relative "bucket"
class HashMap
  attr_accessor :load_factor, :capacity, :current_capacity, :buckets

  def initialize
    @load_factor = 0.75
    @capacity = 17
    @current_capacity = 0
    @buckets = empty_buckets
  end

  def empty_buckets
    buckets = []
    capacity.times { buckets << Bucket.new }
    buckets
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char do |char|
      hash_code = hash_code * prime_number + char.ord
    end

    hash_code
  end

  def replace_buckets
    new_buckets = empty_buckets
    buckets.each do |bucket|
      next if bucket.key.nil?
      index = hash(bucket.key) % capacity
      new_buckets[index] = bucket
    end
    @buckets = new_buckets
  end

  def increase_capacity?
    if current_capacity >= capacity * load_factor
      @capacity = (capacity * 2) + 1
      binding.pry
      @capacity += 2 until capacity.prime?
      replace_buckets
    end
  end

  def set(key, value)
    @current_capacity += 1
    increase_capacity?
    index = hash(key) % capacity
    @buckets[index].key = key
    @buckets[index].value = value
  end

  def get(key)
    index = hash(key) % capacity
    return nil if buckets[index].key.nil?

    buckets[index].value
  end

  def has?(key)
    index = hash(key) % capacity
    if buckets[index].key.nil?
      false
    else
      true
    end
  end
    
end
