defmodule Solution do
  @moduledoc """
  [1456] Maximum Number of Vowels in a Substring of Given Length

  Given a string `s` and an integer `k`, return the maximum number of vowel letters in any substring of `s` with length `k`.
  Vowel letters in English are 'a', 'e', 'i', 'o', and 'u'.

  Constraints:
    1 <= k <= s.length

  Examples:
    max_vowels("abciiidef", 3)
    => 3 (substring "iii" contains 3/3 vowel letters)

    max_vowels("aeiou", 2)
    => 2 (any substring of length 2 contains 2/2 vowels)

    max_vowels("leetcode", 3)
    => 2 ("lee", "eet" and "ode" contain 2/3 vowels)

  Additional Testcases:
    "ooookaushdikuashas", 4
    "singasong", 1
    "rrrrrryyyyyy", 5
    "weallloveyou", 7
    "abciiidef", 9
    "a", 1
    "ab", 1
    "ba", 1
    "singasong", 2
    "aeiuo", 5
    "smaoortooo", 7

  Link: https://leetcode.com/problems/maximum-number-of-vowels-in-a-substring-of-given-length
  """
  @spec max_vowels(s :: String.t, k :: integer) :: integer
  def max_vowels(s, k) do
    t = String.to_charlist(s) |> List.to_tuple()

    first_k = for i <- 0..(k - 1), reduce: 0 do
      acc -> acc + vowel?(elem(t, i))
    end

    do_slide(t, first_k, first_k, 0, k)
  end

  defp do_slide(t, _, best, left, k) when left + k >= tuple_size(t), do: best
  defp do_slide(t, sum, best, left, k) do
    sum = sum + vowel?(elem(t, left + k)) - vowel?(elem(t, left))
    do_slide(t, sum, max(sum, best), left + 1, k)
  end

  defp vowel?(charcode) do
    if charcode in [?a, ?e, ?i, ?o, ?u], do: 1, else: 0
  end
end
