defmodule Solution do
  @moduledoc """
  [704] Binary Search (1)

  Given an array of integers `nums` which is sorted in ascending order, and an integer `target`, write a function to search for `target` in `nums`. If `target` exists, then return its index. Otherwise, return -1.

  You must write an algorithm with O(log n) runtime complexity.

  Note: While `Solution.do_binary_search/1` is O(log n), as elem/2 access is O(1), the overall time complexity is O(n).
        List.to_tuple/1 is unavoidable (Elixir lists are linked lists, so conversion is O(n)).
        -> O(n) + O(log n) = O(n)

  Link: https://leetcode.com/problems/binary-search
  """
  @spec search(nums :: [integer], target :: integer) :: integer
  def search(nums, target) do
    t_nums = List.to_tuple(nums)
    do_binary_search(t_nums, target, 0, tuple_size(t_nums) - 1)
  end


  defp do_binary_search(_, _, left, right) when left > right, do: -1

  defp do_binary_search(t_nums, target, left, right) do
    midIdx = div(left + right, 2)
    midVal = elem(t_nums, midIdx)

    cond do
      target < midVal -> do_binary_search(t_nums, target, left, midIdx - 1)
      target > midVal -> do_binary_search(t_nums, target, midIdx + 1, right)
      true -> midIdx
    end
  end
end
