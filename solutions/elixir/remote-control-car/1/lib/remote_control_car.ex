defmodule RemoteControlCar do
  @enforce_keys [:nickname]
  defstruct [:nickname, battery_percentage: 100, distance_driven_in_meters: 0]

  def new() do
    %RemoteControlCar{nickname: "none"}
  end

  def new(nickname) do
    %RemoteControlCar{nickname: nickname}
  end

  def display_distance(%RemoteControlCar{distance_driven_in_meters: distance}) do
    "#{distance} meters"
  end

  def display_battery(%RemoteControlCar{battery_percentage: battery}) do
    if battery == 0 do
      "Battery empty"
    else
      "Battery at #{battery}%"
    end
  end

  def drive(%RemoteControlCar{
        nickname: nickname,
        battery_percentage: battery,
        distance_driven_in_meters: distance
      }) do
    if battery > 0 do
      %RemoteControlCar{
        nickname: nickname,
        battery_percentage: battery - 1,
        distance_driven_in_meters: distance + 20
      }
    else
      %RemoteControlCar{
        nickname: nickname,
        battery_percentage: battery,
        distance_driven_in_meters: distance
      }
    end
  end
end
