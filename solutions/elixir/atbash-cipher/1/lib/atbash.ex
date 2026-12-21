defmodule Atbash do
  @doc """
  Encode a given plaintext to the corresponding ciphertext

  ## Examples

  iex> Atbash.encode("completely insecure")
  "xlnko vgvob rmhvx fiv"
  """
  @spec encode(String.t()) :: String.t()
  def encode(plaintext) do
    plaintext
    |> String.downcase()
    |> String.replace(~r/[\s,;:!\?\.]/, "")
    |> String.to_charlist()
    |> Enum.map(&convert/1)
    |> Enum.chunk_every(5)
    |> Enum.intersperse(~c" ")
    |> List.to_string()
  end

  @spec decode(String.t()) :: String.t()
  def decode(cipher) do
    cipher
    |> String.to_charlist()
    |> Enum.map(&convert/1)
    |> List.to_string()
    |> String.replace(~r/\s/, "")
  end

  defp convert(letter) do
    cond do
      ?a <= letter and letter <= ?z -> ?z - letter + ?a
      ?A <= letter and letter <= ?Z -> ?Z - letter + ?A
      true -> letter
    end
  end
end
