defmodule ProteinTranslation do
  @doc """
  Given an RNA string, return a list of proteins specified by codons, in order.
  """
  @spec of_rna(String.t()) :: {:ok, list(String.t())} | {:error, String.t()}
  def of_rna(rna) do
    results =
      Regex.scan(~r/.{1,3}/u, rna)
      |> List.flatten()
      |> Enum.map(&of_codon/1)
      |> Enum.take_while(fn {_, codon} -> codon != "STOP" end)

    if Enum.any?(results, fn {status, _} -> status == :error end) do
      {:error, "invalid RNA"}
    else
      {:ok, Enum.map(results, fn {:ok, codon} -> codon end)}
    end
  end

  @doc """
  Given a codon, return the corresponding protein

  UGU -> Cysteine
  UGC -> Cysteine
  UUA -> Leucine
  UUG -> Leucine
  AUG -> Methionine
  UUU -> Phenylalanine
  UUC -> Phenylalanine
  UCU -> Serine
  UCC -> Serine
  UCA -> Serine
  UCG -> Serine
  UGG -> Tryptophan
  UAU -> Tyrosine
  UAC -> Tyrosine
  UAA -> STOP
  UAG -> STOP
  UGA -> STOP
  """
  @spec of_codon(String.t()) :: {:ok, String.t()} | {:error, String.t()}
  def of_codon(codon) do
    case codon do
      x when x in ["UGU", "UGC"] -> {:ok, "Cysteine"}
      x when x in ["UUA", "UUG"] -> {:ok, "Leucine"}
      "AUG" -> {:ok, "Methionine"}
      x when x in ["UUU", "UUC"] -> {:ok, "Phenylalanine"}
      x when x in ["UCU", "UCC", "UCA", "UCG"] -> {:ok, "Serine"}
      "UGG" -> {:ok, "Tryptophan"}
      x when x in ["UAU", "UAC"] -> {:ok, "Tyrosine"}
      x when x in ["UAA", "UAG", "UGA"] -> {:ok, "STOP"}
      _ -> {:error, "invalid codon"}
    end
  end
end
