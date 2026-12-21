defmodule SumOfMultiples do
  @doc """
  Adds up all numbers from 1 to a given end number that are multiples of the factors provided.
  """
  @spec to(non_neg_integer, [non_neg_integer]) :: non_neg_integer
  def to(limit, factors) do
    Enum.reduce(factors, MapSet.new(), fn factor, acc ->
      if factor == 0 or limit <= 1 do
        MapSet.put(acc, 0)
      else
        factor..(limit - 1)//factor
        |> Enum.to_list()
        |> Enum.into(acc)
      end
    end)
    |> MapSet.to_list()
    |> Enum.sum()
  end
end
