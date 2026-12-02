file = File.readlines("input.txt", chomp: true)
top_3 = file.tally.min_by(3) {|num, tally| tally}
product = top_3.reduce(1) {|acc, item| acc * item.first.to_i}
p product
