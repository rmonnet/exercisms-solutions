# Use the Plot struct as it is provided
defmodule Plot do
  @enforce_keys [:plot_id, :registered_to]
  defstruct [:plot_id, :registered_to]
end

defmodule CommunityGarden do
  def start(opts \\ []) do
    Agent.start(fn -> {opts, [], 1} end)
  end

  def list_registrations(pid) do
    Agent.get(pid, fn {_, plots, _} -> plots end)
  end

  def register(pid, register_to) do
    Agent.get_and_update(pid, fn {opts, plots, next_plot_id} ->
      new_plot = %Plot{plot_id: next_plot_id, registered_to: register_to}
      {new_plot, {opts, [new_plot | plots], next_plot_id + 1}}
    end)
  end

  def release(pid, plot_id) do
    Agent.update(pid, fn {opts, plots, next_plot_id} ->
      updated_plots = Enum.filter(plots, fn plot -> plot.plot_id != plot_id end)
      {opts, updated_plots, next_plot_id}
    end)
  end

  def get_registration(pid, plot_id) do
    case Agent.get(pid, fn {opts, plots, next_plot_id} ->
           Enum.find(plots, fn plot -> plot.plot_id == plot_id end)
         end) do
      nil -> {:not_found, "plot is unregistered"}
      plot -> plot
    end
  end
end
