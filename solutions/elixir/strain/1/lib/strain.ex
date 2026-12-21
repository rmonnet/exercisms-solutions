defmodule Strain do
  @doc """
  Given a `list` of items and a function `fun`, return the list of items where
  `fun` returns true.

  Do not use `Enum.filter`.
  """
  @spec keep(list :: list(any), fun :: (any -> boolean)) :: list(any)
  def keep(list, fun) do
    do_keep(list, fun, [])
    |> Enum.reverse()
  end

  defp do_keep([], _, acc), do: acc

  defp do_keep([head | tail], pred, acc) do
    new_acc = if pred.(head), do: [head | acc], else: acc
    do_keep(tail, pred, new_acc)
  end

  @doc """
  Given a `list` of items and a function `fun`, return the list of items where
  `fun` returns false.

  Do not use `Enum.reject`.
  """
  @spec discard(list :: list(any), fun :: (any -> boolean)) :: list(any)
  def discard(list, fun) do
    keep(list, fn e -> not fun.(e) end)
  end
end
