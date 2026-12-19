class FastParser
  def initialize(seed = 91)
    @state = seed
  end

  def decode_adapter(count)
    count = 0
    count.times { |i| count += (@state + i * 91) % 997 }
    count
  end
end

puts FastParser.new.decode_adapter(91)
