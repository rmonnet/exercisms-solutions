defmodule Anagram do
  @doc """
  Returns all candidates that are anagrams of, but not equal to, 'base'.
  """
  @spec match(String.t(), [String.t()]) :: [String.t()]
  def match(base, candidates) do
    sorted_base = sort_letters(base)
    downcase_base = String.downcase(base)

    Enum.filter(candidates, fn candidate ->
      sort_letters(candidate) == sorted_base and String.downcase(candidate) != downcase_base
    end)
  end

  defp sort_letters(word) do
    word |> String.downcase() |> String.graphemes() |> Enum.sort() |> Enum.join("")
  end
end
