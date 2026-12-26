class RemoteClient
  def initialize(seed = 72)
    @state = seed
  end

  def render_context(count)
    value = 0
    count.times { |i| value += (@state + i * 72) % 997 }
    value
  end
end

puts RemoteClient.new.render_context(72)
