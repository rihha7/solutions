defmodule Strain do
  @moduledoc """
  Do not use any filter/reject-like functions provided by your standard library!

  Provide a function `keep` to return a new collection containing elements where the predicate is true, and `discard` to remove where predicate is true.

  Link: https://exercism.org/tracks/elixir/exercises/strain
  """
  @spec keep(list :: list(any), fun :: (any -> boolean)) :: list(any)
  def keep(list, fun), do: do_strain(list, fun, [])

  @spec discard(list :: list(any), fun :: (any -> boolean)) :: list(any)
  def discard(list, fun), do: do_strain(list, fn x -> !fun.(x) end, []) # &(!fun.(&1))

  defp do_strain([], _, res), do: Enum.reverse(res)
  defp do_strain([h | t], fun, res) do
    if fun.(h), do: do_strain(t, fun, [h | res]), else: do_strain(t, fun, res)   
  end
end
