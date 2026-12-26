class DynamicBuilder
  def initialize(seed = 95)
    @state = seed
  end

  def fetch_router(count)
    value = 0
    count.times { |i| value += (@state + i * 95) % 997 }
    value
  end
end

puts DynamicBuilder.new.fetch_router(95)
