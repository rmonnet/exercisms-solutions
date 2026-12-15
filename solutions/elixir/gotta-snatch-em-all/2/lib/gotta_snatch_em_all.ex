defmodule GottaSnatchEmAll do
  @type card :: String.t()
  @type collection :: MapSet.t(card())

  @spec new_collection(card()) :: collection()
  def new_collection(card) do
    MapSet.new([card])
  end

  @spec add_card(card(), collection()) :: {boolean(), collection()}
  def add_card(card, collection) do
    card_in_collection = MapSet.member?(collection, card)
    new_collection = MapSet.put(collection, card)
    {card_in_collection, new_collection}
  end

  @spec trade_card(card(), card(), collection()) :: {boolean(), collection()}
  def trade_card(your_card, their_card, collection) do
    can_trade =
      MapSet.member?(collection, your_card) and not MapSet.member?(collection, their_card)

    updated_collection = collection |> MapSet.delete(your_card) |> MapSet.put(their_card)
    {can_trade, updated_collection}
  end

  @spec remove_duplicates([card()]) :: [card()]
  def remove_duplicates(cards) do
    cards |> MapSet.new() |> MapSet.to_list() |> Enum.sort()
  end

  @spec extra_cards(collection(), collection()) :: non_neg_integer()
  def extra_cards(your_collection, their_collection) do
    your_collection |> MapSet.difference(their_collection) |> MapSet.size()
  end

  @spec boring_cards([collection()]) :: [card()]
  def boring_cards([]), do: []

  def boring_cards(collections) do
    Enum.reduce(collections, fn collection, acc -> MapSet.intersection(collection, acc) end)
    |> MapSet.to_list()
    |> Enum.sort()
  end

  @spec total_cards([collection()]) :: non_neg_integer()
  def total_cards([]), do: 0

  def total_cards(collections) do
    Enum.reduce(collections, fn collection, acc -> MapSet.union(collection, acc) end)
    |> MapSet.size()
  end

  @spec split_shiny_cards(collection()) :: {[card()], [card()]}
  def split_shiny_cards(collection) do
    {shiny_set, other_set} =
      MapSet.split_with(collection, fn card -> String.starts_with?(card, "Shiny") end)

    {MapSet.to_list(shiny_set) |> Enum.sort(), MapSet.to_list(other_set) |> Enum.sort()}
  end
end
