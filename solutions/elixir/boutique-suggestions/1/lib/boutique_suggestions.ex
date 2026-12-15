defmodule BoutiqueSuggestions do
  def get_combinations(tops, bottoms, options \\ []) do
    combos =
      for top <- tops, bottom <- bottoms, top[:base_color] != bottom[:base_color] do
        {top, bottom}
      end

    max_price = Keyword.get(options, :maximum_price, 100.0)
    Enum.filter(combos, fn {top, bottom} -> top.price + bottom.price <= max_price end)
  end
end
