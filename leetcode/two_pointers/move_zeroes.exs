defmodule Solution do
  @moduledoc """
  [283] Move Zeroes

  Given an integer array `nums`, move all 0's to the end of it while maintaining the relative order of the non-zero elements.
  
  Examples:
    move_zeroes([0,1,0,3,12])
    => [1,3,12,0,0]

    move_zeroes([0])
    => [0]

  Link: https://leetcode.com/problems/move-zeroes
  """
  @spec move_zeroes(nums :: [integer()]) :: [integer()]
  def move_zeroes(nums), do: two_pointers(List.to_tuple(nums), 0, 0)

  defp two_pointers(t_nums, _, right) when right >= tuple_size(t_nums),
    do: Tuple.to_list(t_nums)

  defp two_pointers(t_nums, left, right) do
    right_val = elem(t_nums, right)

    if right_val == 0 do
      two_pointers(t_nums, left, right + 1)
    else
      left_val = elem(t_nums, left)
      t_nums = put_elem(t_nums, left, right_val)
      t_nums = put_elem(t_nums, right, left_val)

      two_pointers(t_nums, left + 1, right + 1)
    end
  end
end


# Enum.reduce/3
defmodule Solution2 do
  @spec move_zeroes(nums :: [integer()]) :: [integer()]
  def move_zeroes(nums) do
    Enum.reduce(nums, {[], 0}, fn n, {list, zeroes} ->
      if n == 0, do: {list, zeroes + 1}, else: {[n | list], zeroes}
    end)
    |> append_zeroes()
  end

  defp append_zeroes({list, 0}), do: Enum.reverse(list)
  defp append_zeroes({list, zeroes}), do: append_zeroes({[0 | list], zeroes - 1})
end


# Pattern matching
defmodule Solution3 do
  @spec move_zeroes([integer()]) :: [integer()]
  def move_zeroes(nums), do: do_rearrange(nums, 0, [])

  defp do_rearrange([], zeroes, res),
    do: do_append_zeroes(zeroes, res)
  defp do_rearrange([0 | t], zeroes, res),
    do: do_rearrange(t, zeroes + 1, res)
  defp do_rearrange([h | t], zeroes, res),
    do: do_rearrange(t, zeroes, [h | res])

  defp do_append_zeroes(0, res),
    do: Enum.reverse(res)
  defp do_append_zeroes(zeroes, res),
    do: do_append_zeroes(zeroes - 1, [0 | res])
end






defmodule Test do
  def list_to_string(list), do: "[#{Enum.join(list, ", ")}]"
end

testcases = [
  {[0,1,0,3,12], [1,3,12,0,0]},
  {[16601,78714,11653,-45162,0,-22859,0,36007,19143,-91750,0,-45361,-10715,46528,-91518,-36985,59578,76628,-87592,89803,0,-41430,44290,59831,41824,-30916,-6521,61614,46035,39346,0,0,32417], [16601, 78714, 11653, -45162, -22859, 36007, 19143, -91750, -45361, -10715, 46528, -91518, -36985, 59578, 76628, -87592, 89803, -41430, 44290, 59831, 41824, -30916, -6521, 61614, 46035, 39346, 32417, 0, 0, 0, 0, 0, 0]},
  {[45192,0,-659,-52359,-99225,-75991,0,-15155,27382,59818,0,-30645,-17025,81209,887,64648], [45192, -659, -52359, -99225, -75991, -15155, 27382, 59818, -30645, -17025, 81209, 887, 64648, 0, 0, 0]},
  {[0, 0, 0, 0, 0, 0, 1], [1, 0, 0, 0, 0, 0, 0]},
  {[0], [0]},
  {[1, 0, 0], [1, 0, 0]},
  {[4,2,4,0,0,3,0,5,1,0], [4, 2, 4, 3, 5, 1, 0, 0, 0, 0]},
  {[1,4,5,9,11,0,0,1,2,3,4], [1, 4, 5, 9, 11, 1, 2, 3, 4, 0, 0]},
  {[4,0,-6,-5,-9,-7,0,-1,2,5], [4, -6, -5, -9, -7, -1, 2, 5, 0, 0]},
]


for {test, expected} <- testcases do
  got = Solution3.move_zeroes(test)
  reaction = got === expected and "✅" || "❌"
  IO.puts("=====\nmove_zeroes(#{Test.list_to_string(test)}), got: #{Test.list_to_string(got)}, expected: #{Test.list_to_string(expected)} #{reaction}")
end
