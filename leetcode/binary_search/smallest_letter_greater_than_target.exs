defmodule Solution do
  @moduledoc """
  [744] Find Smallest Letter Greater Than Target (3)

  Additional testcases:
    ["e","e","e","e","e","e","n","n","n","n"]
    "e"
    ["c","f","j"]
    "g"
    ["c","f","j"]
    "d"
    ["c","f","j", "k", "m", "p"]
    "l"
    ["a","b","b","b","c","c","d"]
    "b"

  Link: https://leetcode.com/problems/find-smallest-letter-greater-than-target/
  """
  @spec next_greatest_letter(letters :: [char], target :: char) :: char
  def next_greatest_letter(letters, target) do
    t_letters = List.to_tuple(letters)
    do_binary_search(t_letters, target, 0, tuple_size(t_letters) - 1)
  end

  defp do_binary_search(t_letters, _, left, right) when left > right,
    do: elem(t_letters, rem(left, tuple_size(t_letters)))

  defp do_binary_search(t_letters, target, left, right) do
    midIdx = div(left + right, 2)
    midVal = elem(t_letters, midIdx)

    if target < midVal do
      do_binary_search(t_letters, target, left, midIdx - 1)
    else
      do_binary_search(t_letters, target, midIdx + 1, right)
    end
  end
end

