defmodule BasketballWebsite do
  def extract_from_path(data, path) do
    keys = String.split(path, ".")
    extract_from_map(data, keys)
  end

  defp extract_from_map(nil, _) do
    nil
  end

  defp extract_from_map(map, [key]) do
    map[key]
  end

  defp extract_from_map(map, [first_key | other_keys]) do
    extract_from_map(map[first_key], other_keys)
  end

  def get_in_path(data, path) do
    keys = String.split(path, ".")
    get_in(data, keys)
  end
end
