defmodule BottleSong do
  @moduledoc """
  Handles lyrics of the popular children song: Ten Green Bottles
  """

  @variants [
    {"One", "no", "", "s"},
    {"Two", "one", "s", ""},
    {"Three", "two", "s", "s"},
    {"Four", "three", "s", "s"},
    {"Five", "four", "s", "s"},
    {"Six", "five", "s", "s"},
    {"Seven", "six", "s", "s"},
    {"Eight", "seven", "s", "s"},
    {"Nine", "eight", "s", "s"},
    {"Ten", "nine", "s", "s"}
  ]

  @spec recite(pos_integer, pos_integer) :: String.t()
  def recite(start_bottle, take_down) do
    Enum.map(start_bottle..(start_bottle - take_down + 1)//-1, fn level ->
      verse(Enum.at(@variants, level - 1))
    end)
    |> Enum.join("\n\n")
  end

  defp verse({current, next, current_ending, next_ending}) do
    """
    #{current} green bottle#{current_ending} hanging on the wall,
    #{current} green bottle#{current_ending} hanging on the wall,
    And if one green bottle should accidentally fall,
    There'll be #{next} green bottle#{next_ending} hanging on the wall.\
    """
  end
end
