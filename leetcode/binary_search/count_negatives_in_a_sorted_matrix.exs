defmodule Solution do
  @moduledoc """
  [1351] Count Negative Numbers in a Sorted Matrix (4)

  Given a m x n matrix `grid` which is sorted in non-increasing order both row-wise and column-wise, return the number of negative numbers in `grid`.

  Additional Testcases:
    [[-1,-2,-3]]
    [[-1]]
    [[0]]
    [[0, 0], [0, 0]]
    [[-1, -1], [-1, -1]]
    [[1, 0], [0, -1]]
    [[0, -1], [-1, -2]]
    [[0, -1, -2], [0, -1, -2], [0, -1, -2]]
    [[1, -1], [0, -2]]
    [[-1, -2, -3], [-4, -5, -6], [-7, -8, -9]]
    [[1, -1, -2], [0, -1, -3], [-1, -2, -4]]

  Link: https://leetcode.com/problems/count-negative-numbers-in-a-sorted-matrix
  """
  @spec count_negatives(grid :: [[integer()]]) :: integer()
  def count_negatives(grid) do
    Enum.reduce(grid, 0, fn list, output ->
      tuple = List.to_tuple(list)
      output + do_binary_search(tuple, -1, 0, tuple_size(tuple) - 1, tuple_size(tuple))
    end)
  end

  defp do_binary_search(_, _, left, right, size) when left > right,
    do: size - left

  defp do_binary_search(tuple, target, left, right, size) do
    midIdx = div(left + right, 2)
    midVal = elem(tuple, midIdx)

    if midVal <= target,
      do: do_binary_search(tuple, target, midIdx + 1, right, size),
      else: do_binary_search(tuple, target, left, midIdx - 1, size)
  end
end
