file = File.readlines("input.txt", chomp: true)
grid = file.map(&:chars)
rows = grid.length
cols = grid.first.length
points = []
(0...rows).each do |r|
  (0...cols).each do |c|
    points << [c, r] if grid[r][c] == "#"
  end
end
point_set = points.to_set
found = 0

points.combination(2) do |(x1,y1), (x2,y2)|
  dx = x2 - x1
  dy = y2 - y1

  [[-dy, dx], [dy, -dx]].each do |px, py|
    p3 = [x2 + px, y2 + py]
    p4 = [x1 + px, y1 + py]

    if point_set.include?(p3) && point_set.include?(p4)
      found += 1
    end
  end
end

p found / 4
