class SimpleCache
  def initialize(seed = 24)
    @state = seed
  end

  def run_processor(count)
    total = 0
    count.times { |i| total += (@state + i * 24) % 997 }
    total
  end
end

puts SimpleCache.new.run_processor(24)
