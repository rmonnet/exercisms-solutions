defmodule BinarySearchTree do
  @type bst_node :: %{data: any, left: bst_node | nil, right: bst_node | nil}

  @doc """
  Create a new Binary Search Tree with root's value as the given 'data'
  """
  @spec new(any) :: bst_node
  def new(data) do
    %{data: data, left: nil, right: nil}
  end

  @doc """
  Creates and inserts a node with its value as 'data' into the tree.
  """
  @spec insert(bst_node, any) :: bst_node
  def insert(%{data: d, left: l, right: r} = tree, data) do
    if data <= d do
      if l do
        %{tree | left: insert(l, data)}
      else
        %{tree | left: new(data)}
      end
    else
      if r do
        %{tree | right: insert(r, data)}
      else
        %{tree | right: new(data)}
      end
    end
  end

  @doc """
  Traverses the Binary Search Tree in order and returns a list of each node's data.
  """
  @spec in_order(bst_node) :: [any]
  def in_order(tree) do
    do_in_order(tree)
    |> List.flatten()
  end

  defp do_in_order(nil), do: []

  defp do_in_order(%{data: d, left: l, right: r} = tree) do
    [do_in_order(l), d, do_in_order(r)]
  end
end
