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
      next if bucket.keys.empty?
      new_buckets[index_of(bucket.keys.first)] = bucket
    end
    @buckets = new_buckets
  end

  def increase_capacity?
    if current_capacity > capacity * load_factor
      @capacity = (capacity * 2) + 1
      @capacity += 2 until capacity.prime?
      replace_buckets
    end
  end

  def get(key)
    return nil unless buckets[index_of(key)].key_exist?(key)
    buckets[index_of(key)].value_of(key)
  end

  def has?(key)
    buckets[index_of(key)].key_exist?(key)
  end

  def set(key, value)
    @current_capacity += 1 unless has?(key)
    increase_capacity?
    @buckets[index_of(key)].append(key, value)
  end

  def remove(key)
    return nil unless has?(key)

    @current_capacity -= 1
    deleted_value = buckets[index_of(key)].value_of(key)
    @buckets[index_of(key)].remove_key(key)
    deleted_value
  end

  def length
    current_capacity
  end

  def clear
    @capacity = 17
    @current_capacity = 0
    @buckets = empty_buckets
  end

  def keys
    keys = []
    buckets.each do |bucket|
      next if bucket.keys.empty?

      keys += bucket.keys
    end
    keys
  end

  def values
    values = []
    buckets.each do |bucket|
      next if bucket.keys.empty?

      values += bucket.values
    end
    values
  end

  def entries
    pairs = []
    buckets.each do |bucket|
      next if bucket.keys.empty?

      pairs += bucket.pairs
    end
    pairs
  end
end
