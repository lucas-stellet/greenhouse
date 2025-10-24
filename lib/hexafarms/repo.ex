defmodule Hexafarms.Repo do
  use Ecto.Repo,
    otp_app: :hexafarms,
    adapter: Ecto.Adapters.Postgres
end
