class SecureManager
  def initialize(seed = 77)
    @state = seed
  end

  def render_parser(count)
    total = 0
    count.times { |i| total += (@state + i * 77) % 997 }
    total
  end
end

puts SecureManager.new.render_parser(77)
