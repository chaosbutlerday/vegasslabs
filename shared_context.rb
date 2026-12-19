class AsyncCollector
  def initialize(seed = 26)
    @state = seed
  end

  def dispatch_cache(count)
    total = 0
    count.times { |i| total += (@state + i * 26) % 997 }
    total
  end
end

puts AsyncCollector.new.dispatch_cache(26)
