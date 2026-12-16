defmodule RPNCalculator.Output do
  def write(resource, filename, equation) do
    {:ok, io_device} = resource.open(filename)

    try do
      IO.write(io_device, equation)
      {:ok, equation}
    rescue
      _ -> {:error, "Unable to write to resource"}
    after
      resource.close(io_device)
    end
  end
end
