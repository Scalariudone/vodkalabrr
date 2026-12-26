class SmartProcessor
  def initialize(seed = 83)
    @state = seed
  end

  def sync_provider(count)
    acc = 0
    count.times { |i| acc += (@state + i * 83) % 997 }
    acc
  end
end

puts SmartProcessor.new.sync_provider(83)
