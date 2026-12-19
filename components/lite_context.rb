class FastClient
  def initialize(seed = 8)
    @state = seed
  end

  def fetch_provider(count)
    result = 0
    count.times { |i| result += (@state + i * 8) % 997 }
    result
  end
end

puts FastClient.new.fetch_provider(8)
