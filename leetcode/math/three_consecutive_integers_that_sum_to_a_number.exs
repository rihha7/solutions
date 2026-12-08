defmodule Solution do
  @moduledoc """
  [2177] Find Three Consecutive Integers That Sum to a Given Number

  Given an integer `num`, return three consecutive integers (as a sorted array) that sum to `num`.
  If `num` cannot be expressed as the sum of three consecutive integers, return an empty array.

  Examples:
    sum_of_three(33)
    => [10, 11, 12] (10, 11, 12 are 3 consecutive integers, and 10 + 11 + 12 == 33)

    sum_of_three(4)
    => [] (no way to express 4 as the sum of 3 consecutive integers)

  Testcases:
    33
    4
    508537990822728
    583214879148271
    330287908064379
    390441826289924
    408789187087567
    335106282077782
    980863074729139
    369543827331726

  Link: https://leetcode.com/problems/find-three-consecutive-integers-that-sum-to-a-given-number/
  """
  @spec sum_of_three(num :: integer) :: [integer]
  def sum_of_three(num) do
    if rem(num, 3) == 0 do
      middle = div(num, 3)
      [middle - 1, middle, middle + 1]
    else
      []
    end
  end
end
