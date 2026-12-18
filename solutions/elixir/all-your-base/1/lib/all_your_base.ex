defmodule AllYourBase do
  @doc """
  Given a number in input base, represented as a sequence of digits, converts it to output base,
  or returns an error tuple if either of the bases are less than 2
  """

  @spec convert(list, integer, integer) :: {:ok, list} | {:error, String.t()}
  def convert(_, input_base, _) when input_base < 2, do: {:error, "input base must be >= 2"}
  def convert(_, _, output_base) when output_base < 2, do: {:error, "output base must be >= 2"}

  def convert(digits, input_base, output_base) do
    if Enum.any?(digits, fn digit -> digit < 0 or digit >= input_base end) do
      {:error, "all digits must be >= 0 and < input base"}
    else
      {:ok,
       digits
       |> to_base_10(input_base)
       |> from_base_10(output_base)}
    end
  end

  defp to_base_10(list, base) do
    Enum.reduce(list, 0, fn digit, acc -> acc * base + digit end)
  end

  defp from_base_10(number, base, acc \\ [])

  defp from_base_10(0, _, []), do: [0]

  defp from_base_10(0, _, acc), do: acc

  defp from_base_10(number, base, acc) do
    digit = rem(number, base)
    from_base_10(div(number, base), base, [digit | acc])
  end
end
