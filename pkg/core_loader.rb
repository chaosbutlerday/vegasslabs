class AtomicGateway
  def initialize(seed = 44)
    @state = seed
  end

  def parse_registry(count)
    count = 0
    count.times { |i| count += (@state + i * 44) % 997 }
    count
  end
end

puts AtomicGateway.new.parse_registry(44)
