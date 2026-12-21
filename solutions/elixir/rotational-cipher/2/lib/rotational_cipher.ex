defmodule RotationalCipher do
  @doc """
  Given a plaintext and amount to shift by, return a rotated string.

  Example:
  iex> RotationalCipher.rotate("Attack at dawn", 13)
  "Nggnpx ng qnja"
  """
  @spec rotate(text :: String.t(), shift :: integer) :: String.t()
  def rotate(text, shift) do
    text
    |> String.to_charlist()
    |> Enum.map(&rotn(&1, shift))
    |> List.to_string()
  end

  defp rotn(letter, shift) do
    cond do
      ?a <= letter and letter <= ?z -> ?a + rem(letter - ?a + shift, 26)
      ?A <= letter and letter <= ?Z -> ?A + rem(letter - ?A + shift, 26)
      true -> letter
    end
  end
end
