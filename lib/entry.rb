class Entry
  attr_accessor :key, :value, :next_entry

  def initialize(key = nil, value = nil, next_entry = nil)
    self.key = key
    self.value = value
    self.next_entry = next_entry
  end
end
