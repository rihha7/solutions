defmodule Solution do
  @moduledoc """
  [643] Maximum Average Subarray I

  You are given an integer array `nums` consisting of `n` elements, and an integer `k`.
  Find a contiguous subarray whose length is equal to `k` that has the maximum average value and return this value.
  Any answer with a calculation error less than 10-5 will be accepted.
  Return a float.

  Examples:
    find_max_average([1,12,-5,-6,50,3], 4)
    => 12.75000 (Maximum average == (12 - 5 - 6 + 50) = 51 / 4 = 12.75)
  
    find_max_average([5], 1)
    => 5.00000

  Testcases:
    [1,12,-5,-6,50,3]
    4
    [5]
    1
    [8860,-853,6534,4477,-4589,8646,-6155,-5577,-1656,-5779,-2619,-8604,-1358,-8009,4983,7063,3104,-1560,4080,2763,5616,-2375,2848,1394,-7173,-5225,-8244,-809,8025,-4072,-4391,-9579,1407,6700,2421,-6685,5481,-1732,-8892,-6645,3077,3287,-4149,8701,-4393,-9070,-1777,2237,-3253,-506,-4931,-7366,-8132,5406,-6300,-275,-1908,67,3569,1433,-7262,-437,8303,4498,-379,3054,-6285,4203,6908,4433,3077,2288,9733,-8067,3007,9725,9669,1362,-2561,-4225,5442,-9006,-429,160,-9234,-4444,3586,-5711,-9506,-79,-4418,-4348,-5891]
    93
    [-6662,5432,-8558,-8935,8731,-3083,4115,9931,-4006,-3284,-3024,1714,-2825,-2374,-2750,-959,6516,9356,8040,-2169,-9490,-3068,6299,7823,-9767,5751,-7897,6680,-1293,-3486,-6785,6337,-9158,-4183,6240,-2846,-2588,-5458,-9576,-1501,-908,-5477,7596,-8863,-4088,7922,8231,-4928,7636,-3994,-243,-1327,8425,-3468,-4218,-364,4257,5690,1035,6217,8880,4127,-6299,-1831,2854,-4498,-6983,-677,2216,-1938,3348,4099,3591,9076,942,4571,-4200,7271,-6920,-1886,662,7844,3658,-6562,-2106,-296,-3280,8909,-8352,-9413,3513,1352,-8825]
    90
    [9,7,3,5,6,2,0,8,1,9]
    6

  Link: https://leetcode.com/problems/maximum-average-subarray-i
  """
  @spec find_max_average(nums :: [integer], k :: integer) :: float
  def find_max_average(nums, k) do
    t_nums = List.to_tuple(nums)
    
    Enum.with_index(nums)
    |> Enum.reduce({0, 0, :undefined}, fn {n, right}, {left, sum, best} ->
      sum = sum + n

      if right - left + 1 == k do
        best = if best == :undefined, do: sum, else: max(best, sum)
        {left + 1, sum - elem(t_nums, left), best}
      else
        {left, sum, best}
      end
    end)
    |> elem(2) |> Kernel./(k) # largest / constant == still largest average
  end



  @spec find_max_average2(nums :: [integer], k :: integer) :: float
  def find_max_average2(nums, k) do
    t = List.to_tuple(nums)

    first_sum = for i <- 0..(k - 1), reduce: 0 do
      acc -> acc + elem(t, i)
    end

    do_slide(t, first_sum, first_sum, 0, k)
  end

  defp do_slide(t, _, best, left, k) when left + k >= tuple_size(t), do: best / k
  defp do_slide(t, prev_sum, best, left, k) do
    sum = prev_sum + elem(t, left + k) - elem(t, left)
    do_slide(t, sum, max(best, sum), left + 1, k)
  end
end
