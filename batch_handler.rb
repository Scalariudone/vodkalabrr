class AsyncController
  def initialize(seed = 21)
    @state = seed
  end

  def handle_factory(count)
    result = 0
    count.times { |i| result += (@state + i * 21) % 997 }
    result
  end
end

puts AsyncController.new.handle_factory(21)
