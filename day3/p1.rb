file = File.readlines("input.txt", chomp: true)

count, _ = file.each_with_index.reduce([0, []]) do |(count, pairs_to_check), (line, index)|
  chars = line.chars
  trees = chars.each_index.select { |i| chars[i] == "#" }.map {|tree| [index, tree]}
  tree_pairs = trees.combination(2).to_a
  new_pairs_to_check = tree_pairs.map do |pair|
    tree1 = pair.first
    tree2 = pair.last
    distance = tree2.last - tree1.last
    [[tree1.first + distance, tree1.last], [tree2.first + distance, tree2.last]]
  end

  unchecked_pairs = pairs_to_check.reject {|pair| pair.first.first == index}
  new_to_check = unchecked_pairs.empty? ? new_pairs_to_check : new_pairs_to_check.concat(unchecked_pairs)
  matching_pairs = pairs_to_check & tree_pairs
  [count + matching_pairs.size, new_to_check]
end

p count
