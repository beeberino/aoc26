"input.txt"
|> File.stream!()
|> Stream.map(&String.trim_trailing(&1, "\n"))
|> Enum.to_list()
|> Enum.frequencies()
|> Enum.sort_by(fn {_num, tally} -> tally end, :desc)
|> Enum.take(3)
|> Enum.reduce(1, fn {x, _y}, acc -> acc * String.to_integer(x) end)
|> IO.inspect()
