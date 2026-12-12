defmodule Solution do
  @moduledoc """
  [34] Find First and Last Position of Element in Sorted Array

  Given an array of integers `nums` sorted in non-decreasing order, find the starting and ending position of a given `target` value.
  If `target` is not found in the array, return [-1, -1].

  Examples:
    search_range([5,7,7,8,8,10], 8)  
    => [3,4]
   
    search_range([5,7,7,8,8,10], 6)  
    => [-1,-1]
   
    search_range([], 0)  
    => [-1,-1]

  Additional Testcases:
    [5,7,7,8,8,10], 8
    [7,8,8,8,8,8,8,8,8,8,8,9], 7
    [7,8,8,8,8,8,8,8,8,8,8,9], 8
    [7,8,8,8,8,8,8,8,8,8,8,9], 10
    [1,2,2,2,2,3,4,5,5,5,5,6,7,8,9,10,11,12,12,12,12,12,13], 2
    [-999985131,-999953607,-999953607,-999915742,-999883817,-999849817,-999822901,-999815377,-999810801,-68594,-49967,20394,114012,999969829,999973689,999975494], -999953607

  Link: https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/
  """
  @spec search_range(nums :: [integer], target :: integer) :: [integer]
  def search_range(nums, target) do
    t = List.to_tuple(nums)
    t_size = tuple_size(t)

    first = do_binary_search(t, 0, t_size - 1, target, -1, :first)
    last = do_binary_search(t, 0, t_size - 1, target, -1, :last)

    [first, last]
  end

  defp do_binary_search(_, left, right, _, result, _) when left > right,
    do: result

  defp do_binary_search(t, left, right, target, result, dir) do
    midIdx = div(left + right, 2)
    midVal = elem(t, midIdx)

    cond do
      target > midVal ->
        do_binary_search(t, midIdx + 1, right, target, result, dir)
      target < midVal ->
        do_binary_search(t, left, midIdx - 1, target, result, dir)
      true ->
        case dir do
          :first -> do_binary_search(t, left, midIdx - 1, target, midIdx, dir)
          :last -> do_binary_search(t, midIdx + 1, right, target, midIdx, dir)
        end
    end
  end
end
