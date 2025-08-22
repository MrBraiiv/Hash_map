require_relative "entry"
class Bucket
  attr_accessor :head

  def initialize
    self.head = nil
  end

  def tail
    entry = head
    return nil if head.nil?

    entry = entry.next_entry until entry.next_entry.nil?
    entry
  end

  def append(key, value)
    if head.nil?
      self.head = Entry.new(key, value)
    else
      tail.next_entry = Entry.new(key, value)
    end
  end

  def key_exist?(key)
    return false if head.nil?

    entry = head
    until entry.nil?
      return true if entry.key == key

      entry = entry.next_entry
    end
    false
  end

  def value_of(key)
    return nil unless key_exist?(key)
    entry = head
    entry = entry.next_entry until entry.key == key
    entry.value
  end

  def keys
    keys = []
    entry = head
    until entry.nil?
      keys << entry.key
      entry = entry.next_entry
    end
    keys
  end

  def values
    values = []
    entry = head
    until entry.nil?
      values << entry.value
      entry = entry.next_entry
    end
    values
  end

  def pairs
    pairs = []
    entry = head
    until entry.nil?
      pairs << [entry.key, entry.value]
      entry = entry.next_entry
    end
    pairs
  end

  def remove_key(key)
    if head.nil? || (head.next_entry.nil? && key_exist?(key))
      @head = nil
    else
      before_entry = head
      until before_entry.next_entry.key == key
        before_entry = before_entry.next_entry
        return nil if before_entry.nil?
      end
      before_entry.next_entry = before_entry.next_entry.next_entry
    end
  end
end
