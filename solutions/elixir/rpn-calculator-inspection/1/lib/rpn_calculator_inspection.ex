defmodule RPNCalculatorInspection do
  def start_reliability_check(calculator, input) do
    {:ok, pid} = Task.start_link(fn -> calculator.(input) end)
    %{input: input, pid: pid}
  end

  def await_reliability_check_result(%{pid: pid, input: input}, results) do
    status =
      receive do
        {:EXIT, ^pid, :normal} -> :ok
        {:EXIT, ^pid, _} -> :error
      after
        100 -> :timeout
      end

    Map.put(results, input, status)
  end

  def reliability_check(calculator, inputs) do
    original_trap_exit = Process.flag(:trap_exit, true)
    tasks = Enum.map(inputs, fn input -> start_reliability_check(calculator, input) end)

    results =
      Enum.reduce(tasks, %{}, fn task, acc -> await_reliability_check_result(task, acc) end)

    Process.flag(:trap_exit, original_trap_exit)
    results
  end

  def correctness_check(calculator, inputs) do
    original_trap_exit = Process.flag(:trap_exit, true)

    tasks =
      Enum.map(inputs, fn input ->
        Task.async(fn -> calculator.(input) end)
      end)

    results = Enum.reduce(tasks, [], fn task, acc -> [Task.await(task, 100) | acc] end)
    Process.flag(:trap_exit, original_trap_exit)
    Enum.reverse(results)
  end
end
