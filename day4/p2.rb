letters = File.readlines("input.txt", chomp: true).flat_map(&:chars)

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

p can_size
