defmodule Pipeline do
  def word_lengths(text) do
    text
    |> String.downcase()
    |> String.split(~r/\W+/, trim: true)
    |> Enum.map(&{&1, String.length(&1)})
    |> Enum.sort_by(fn {_, len} -> -len end)
    |> Enum.take(3)
  end
end

IO.inspect(Pipeline.word_lengths("Elixir makes concurrency delightfully simple"))
