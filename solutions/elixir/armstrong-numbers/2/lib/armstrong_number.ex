defmodule ArmstrongNumber do
  @moduledoc """
  Provides a way to validate whether or not a number is an Armstrong number
  """

  @spec valid?(integer) :: boolean
  def valid?(number) do
    digits = split(number, [])
    number == sum(digits)
  end

  defp split(0, acc), do: acc

  defp split(number, acc) do
    digit = rem(number, 10)
    split(div(number, 10), [digit | acc])
  end

  defp sum(digits) do
    n = length(digits)
    Enum.reduce(digits, 0, fn digit, acc -> acc + Integer.pow(digit, n) end)
  end
end
