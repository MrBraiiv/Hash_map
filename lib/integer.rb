class Integer
  def prime?
    divisitor = 2
    until divisitor > self / 2
      return false if (self % divisitor).zero?

      divisitor += 1
    end
    true
  end
end
