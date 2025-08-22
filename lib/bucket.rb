require_relative "linked_list"
class Bucket
  attr_accessor :key, :value

  def initialize(key = nil, value = nil)
    self.key = key
    self.value = value
  end
end
