defmodule Scrabble do
  @doc """
  Calculate the scrabble score for the word.
  """
  @spec score(String.t()) :: non_neg_integer
  def score(word) do
    word
    |> String.upcase()
    |> String.to_charlist()
    |> Enum.map(&letter_score/1)
    |> Enum.sum()
  end

  defp letter_score(letter) do
    case letter do
      x when x in [?A, ?E, ?I, ?O, ?U, ?L, ?N, ?R, ?S, ?T] -> 1
      x when x in [?D, ?G] -> 2
      x when x in [?B, ?C, ?M, ?P] -> 3
      x when x in [?F, ?H, ?V, ?W, ?Y] -> 4
      ?K -> 5
      x when x in [?J, ?X] -> 8
      x when x in [?Q, ?Z] -> 10
      _ -> 0
    end
  end
end
