defmodule StringSeries do
  @doc """
  Given a string `s` and a positive integer `size`, return all substrings
  of that size. If `size` is greater than the length of `s`, or less than 1,
  return an empty list.
  """
  @spec slices(s :: String.t(), size :: integer) :: list(String.t())
  def slices(s, size) do
    do_slices(String.to_charlist(s), size, [])
    |> Enum.map(&List.to_string/1)
    |> Enum.reverse()
  end

  defp do_slices(digits, size, acc) when length(digits) < size, do: acc
  defp do_slices(_, size, acc) when size <= 0, do: acc

  defp do_slices(digits, size, acc) do
    do_slices(tl(digits), size, [Enum.take(digits, size) | acc])
  end
end
