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

  def index_of(key)
    hash(key) % capacity
  end

  def replace_buckets
    new_buckets = empty_buckets
    buckets.each do |bucket|
      next if bucket.key.nil?
      new_buckets[index_of(bucket.key)] = bucket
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
    @buckets[index_of(key)].key = key
    @buckets[index_of(key)].value = value
  end

  def get(key)
    return nil if buckets[index_of(key)].key.nil?

    buckets[index_of(key)].value
  end

  def has?(key)
    if buckets[index_of(key)].key.nil?
      false
    else
      true
    end
  end

  def remove(key)
    return nil unless has?(key)

    deleted_value = buckets[index_of(key)].value
    @buckets[index_of(key)] = Bucket.new
    deleted_value
  end
end
