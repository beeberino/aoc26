defmodule Day2 do
  def pattern, do: ~w(r o y g b v)

  def instructions, do: File.read!("input.txt") |> String.trim_trailing() |> String.graphemes()

  def get_distance(instructions) do
    pattern_map = pattern() |> Enum.with_index() |> Map.new()

    {_, distance} =
      Enum.reduce(instructions, {0, 0}, fn instruction, {current_index, acc} ->
        next_index = Map.get(pattern_map, instruction)

        if next_index > current_index do
          {next_index, acc + next_index - current_index}
        else
          {next_index, acc + map_size(pattern_map) + next_index - current_index}
        end
      end)

    distance
  end

  def rearrange(instructions) do
    [head | rest] = pattern()
    order = [head | Enum.reverse(rest)]
    tally = instructions |> Enum.frequencies()

    order
    |> Enum.reduce([], fn instruction, acc ->
      acc ++ List.duplicate(instruction, Map.get(tally, instruction, 0))
    end)
  end
end

Day2.instructions() |> Day2.get_distance() |> IO.inspect()
Day2.instructions() |> Day2.rearrange() |> Day2.get_distance() |> IO.inspect()
