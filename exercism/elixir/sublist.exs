defmodule Sublist do
  @moduledoc """
  Provides a function that determines whether `a` is a sublist/superlist, is equal to or unequal to to list `b`.
  
  Link: https://exercism.org/tracks/elixir/exercises/sublist/
  """
  @spec compare([pos_integer()], [pos_integer()]) :: atom()
  def compare([], []), do: :equal
  def compare([], _), do: :sublist
  def compare(_, []), do: :superlist
  
  def compare(a, b) do
    {a, b} = {List.to_tuple(a), List.to_tuple(b)}
    {small, large} = tuple_size(a) < tuple_size(b) and {a, b} || {b, a}
    {size_s, size_l} = {tuple_size(small), tuple_size(large)}

    Enum.reduce_while(0..(size_l - size_s), false, fn i, _ ->
      Enum.reduce_while(0..(size_s - 1), 0, fn j, count ->
        if elem(large, i + j) === elem(small, j), # 1 === 1.0 should return `false`
          do: {:cont, count + 1},
          else: {:halt, count}
      end)
      |> case do
        count when count == size_s -> {:halt, true}
        _ -> {:cont, false}
      end
    end)
    |> case do
      false -> :unequal
      true when size_s == size_l -> :equal
      true when size_s == tuple_size(a) -> :sublist
      _ -> :superlist
    end
  end
end

