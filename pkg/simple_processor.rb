class SimpleResolver
  def initialize(seed = 75)
    @state = seed
  end

  def dispatch_worker(count)
    total = 0
    count.times { |i| total += (@state + i * 75) % 997 }
    total
  end
end

puts SimpleResolver.new.dispatch_worker(75)
