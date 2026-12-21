defmodule PigLatin do
  @doc """
  Given a `phrase`, translate it a word at a time to Pig Latin.
  """
  @spec translate(phrase :: String.t()) :: String.t()
  def translate(phrase) do
    phrase
    |> String.split()
    |> Enum.map(&translate_word/1)
    |> Enum.join(" ")
  end

  defp translate_word(word) do
    cond do
      String.match?(word, ~r/^([aeiou]|xr|yt)/) ->
        "#{word}ay"

      result = Regex.run(~r/^([^aeiou]*qu)(.*)$/, word) ->
        [_, front, back] = result
        "#{back}#{front}ay"

      result = Regex.run(~r/^([^aeiou]+)(y.*)$/, word) ->
        [_, front, back] = result
        "#{back}#{front}ay"

      result = Regex.run(~r/^([^aeiou]+)(.*)$/, word) ->
        [_, front, back] = result
        "#{back}#{front}ay"

      true ->
        word
    end
  end
end
