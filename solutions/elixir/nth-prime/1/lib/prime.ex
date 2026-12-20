defmodule Prime do
  @doc """
  Generates the nth prime.
  """
  @spec nth(pos_integer()) :: pos_integer()
  def nth(count) do
    n = if count > 6, do: count, else: 6
    limit = trunc(n * (:math.log(n) + :math.log(:math.log(n))))
    candidates = Enum.to_list(2..limit)
    do_nth(candidates, count)
  end

  defp do_nth([prime | candidates], count) when count > 0 do
    if count == 1 do
      prime
    else
      do_nth(
        Enum.reject(candidates, fn candidate -> rem(candidate, prime) == 0 end),
        count - 1
      )
    end
  end
end
