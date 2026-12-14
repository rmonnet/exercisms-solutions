defmodule Newsletter do
  def read_emails(path) do
    case File.read(path) do
      {:ok, content} ->
        content |> String.split("\n") |> Enum.filter(fn s -> String.length(s) > 0 end)

      {:error, _} ->
        []
    end
  end

  def open_log(path) do
    File.open!(path, [:write])
  end

  def log_sent_email(pid, email) do
    IO.write(pid, "#{email}\n")
  end

  def close_log(pid) do
    File.close(pid)
  end

  def send_newsletter(emails_path, log_path, send_fun) do
    addresses = read_emails(emails_path)
    pid = open_log(log_path)

    Enum.each(addresses, fn address ->
      if send_fun.(address) == :ok do
        log_sent_email(pid, address)
      end
    end)

    close_log(pid)
  end
end
