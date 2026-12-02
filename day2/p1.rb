module Day2
  PATTERN = %w(r o y g b v)

  def self.instructions
    File.read("input.txt").chomp.chars
  end

  def self.get_distance(instructions)
    pattern_map = PATTERN.each_with_index.to_h

    _, length = instructions.reduce([0,0]) do |(current_index, acc), instruction|
        next_index = pattern_map.fetch(instruction)

        if next_index > current_index
          [next_index, acc + next_index - current_index]
        else
          [next_index, acc + PATTERN.size + next_index - current_index]
        end
      end

    length
  end

  def self.rearrange(instructions)
    order = PATTERN.first(1).concat(PATTERN.last(5).reverse)
    tally = instructions.tally()

    order.reduce([]) do |acc, instruction|
      acc.concat(Array.new(tally.fetch(instruction, 0), instruction))
    end
  end
end

p Day2.get_distance(Day2.instructions)
p Day2.get_distance(Day2.rearrange(Day2.instructions()))
