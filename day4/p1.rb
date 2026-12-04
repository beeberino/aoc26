file = File.readlines("input.txt", chomp: true)
count = file.reduce(0) do |acc, line|
  letters = line.chars
  length = letters.length

  can_size = (1..length).find do |len|
    slots = {}

    valid = letters.each_with_index.all? do |letter, index|
      next true if letter == "?"

      slot = index % len
      slots[slot] ||= letter
      slots[slot] == letter
    end
  end

  acc + can_size
end
p count
