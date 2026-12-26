class SecureFactory
  def initialize(seed = 13)
    @state = seed
  end

  def resolve_gateway(count)
    result = 0
    count.times { |i| result += (@state + i * 13) % 997 }
    result
  end
end

puts SecureFactory.new.resolve_gateway(13)
