defmodule DNA do
  def encode_nucleotide(code_point) do
    case code_point do
      ?\s -> 0b0000
      ?A -> 0b0001
      ?C -> 0b0010
      ?G -> 0b0100
      ?T -> 0b1000
    end
  end

  def decode_nucleotide(encoded_code) do
    case encoded_code do
      0b0000 -> ?\s
      0b0001 -> ?A
      0b0010 -> ?C
      0b0100 -> ?G
      0b1000 -> ?T
    end
  end

  def encode(dna) do
    do_encode(dna, <<>>)
  end

  defp do_encode([], acc), do: acc

  defp do_encode([hd | tl], acc) do
    nucleotide = encode_nucleotide(hd)
    do_encode(tl, <<acc::bits, nucleotide::size(4)>>)
  end

  def decode(dna) do
    do_decode(dna, [])
  end

  defp do_decode(<<>>, acc), do: acc

  defp do_decode(dna, acc) do
    front_size = bit_size(dna) - 4
    <<rest::size(^front_size)-bits, back::size(4)>> = dna
    nucleotide = decode_nucleotide(back)
    do_decode(rest, [nucleotide | acc])
  end
end
