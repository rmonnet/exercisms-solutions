defmodule TopSecret do
  def to_ast(string) do
    Code.string_to_quoted!(string)
  end

  def decode_secret_message_part(ast_node = {op, _, data}, acc) do
    if op == :defp or op == :def do
      {fname, params} =
        case hd(data) do
          {:when, _, [{fname, _, params} | _]} -> {fname, params}
          {fname, _, params} -> {fname, params}
        end

      arity =
        if params == nil do
          0
        else
          length(params)
        end

      truncated_fname = fname |> Atom.to_string() |> String.slice(0, arity)
      {ast_node, [truncated_fname | acc]}
    else
      {ast_node, acc}
    end
  end

  def decode_secret_message_part(ast_node, acc), do: {ast_node, acc}

  def decode_secret_message(string) do
    top_node = to_ast(string)
    secret = do_decode_secret_message(top_node, [])
    secret |> Enum.reverse() |> Enum.join("")
  end

  defp do_decode_secret_message({:__block__, _, nodes}, acc) do
    Enum.reduce(nodes, acc, fn node, acc -> do_decode_secret_message(node, acc) end)
  end

  defp do_decode_secret_message({:defmodule, _, [{:__aliases__, _, _}, [do: node]]}, acc) do
    do_decode_secret_message(node, acc)
  end

  defp do_decode_secret_message(node, acc) do
    {_, new_acc} = decode_secret_message_part(node, acc)
    new_acc
  end
end
