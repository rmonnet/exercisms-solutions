defmodule BoutiqueInventory do
  def sort_by_price(inventory) do
    Enum.sort(inventory, fn a, b -> a[:price] <= b[:price] end)
  end

  def with_missing_price(inventory) do
    Enum.filter(inventory, fn a -> a[:price] == nil end)
  end

  def update_names(inventory, old_word, new_word) do
    Enum.into(inventory, [], fn item ->
      Map.replace(item, :name, String.replace(item[:name], old_word, new_word))
    end)
  end

  def increase_quantity(item, count) do
    Map.replace(
      item,
      :quantity_by_size,
      Map.new(item[:quantity_by_size], fn {size, old_count} -> {size, old_count + count} end)
    )
  end

  def total_quantity(item) do
    Enum.reduce(item[:quantity_by_size], 0, fn {_, count}, acc -> acc + count end)
  end
end
