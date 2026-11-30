defmodule Solution do
  @moduledoc """
  [35] Search Insert Position (2)

  Given a sorted array of distinct integers and a target value, return the index if the target is found. If not, return the index where it would be if it were inserted in order.

  You must write an algorithm with O(log n) runtime complexity.

  Note: While `Solution.do_binary_search/1` is O(log n) as elem/2 access is O(1), the overall time complexity is O(n).
        List.to_tuple/1 is unavoidable (Elixir lists are linked lists, so conversion is O(n)).
        -> O(n) + O(log n) = O(n)

  Link: https://leetcode.com/problems/search-insert-position
  """
  @spec search_insert(nums :: [integer()], target :: integer()) :: non_neg_integer()
  def search_insert(nums, target) do
    t_nums = List.to_tuple(nums)
    do_binary_search(t_nums, target, 0, tuple_size(t_nums) - 1)
  end

  defp do_binary_search(_, _, left, right) when left > right,
    do: left

  defp do_binary_search(t_nums, target, left, right) do
    midIdx = div(left + right, 2)
    midVal = elem(t_nums, midIdx)

    cond do
      target > midVal -> do_binary_search(t_nums, target, midIdx + 1, right)
      target < midVal -> do_binary_search(t_nums, target, left, midIdx - 1)
      true -> midIdx
    end
  end
end
