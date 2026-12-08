import Bitwise

defmodule SecretHandshake do
  @moduledoc """
  Provide a function to convert a number between 1 and 31 to a sequence of actions in the secret handshake.
  The sequence of actions is chosen by looking at the rightmost five bits of the number.

  00001 = wink
  00010 = double blink
  00100 = close your eyes
  01000 = jump
  10000 = Reverse the order of the operations in the secret handshake.

  Link: https://exercism.org/tracks/elixir/exercises/secret-handshake
  """
  @actions { "wink", "double blink", "close your eyes", "jump" }

  @spec commands(code :: integer) :: list(String.t())
  def commands(code), do: do_actions(code, 0, [])

  defp do_actions(0, _, result), do: Enum.reverse(result)
  defp do_actions(n, 4, result),
    do: (n &&& 1) == 1 and result || Enum.reverse(result)
  
  defp do_actions(n, i, result) do
    case n &&& 1 do
      1 -> do_actions(n >>> 1, i + 1, [elem(@actions, i) | result])
      0 -> do_actions(n >>> 1, i + 1, result)
    end  
  end
end
