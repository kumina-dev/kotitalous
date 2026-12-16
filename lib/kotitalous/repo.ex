defmodule Kotitalous.Repo do
  use Ecto.Repo,
    otp_app: :kotitalous,
    adapter: Ecto.Adapters.SQLite3
end
