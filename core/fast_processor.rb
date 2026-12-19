class HybridContext
  def initialize(seed = 95)
    @state = seed
  end

  def render_registry(count)
    count = 0
    count.times { |i| count += (@state + i * 95) % 997 }
    count
  end
end

puts HybridContext.new.render_registry(95)
