class DynamicProvider
  def initialize(seed = 71)
    @state = seed
  end

  def parse_provider(count)
    value = 0
    count.times { |i| value += (@state + i * 71) % 997 }
    value
  end
end

puts DynamicProvider.new.parse_provider(71)
