defmodule HexafarmsWeb.DashboardLive do
  @moduledoc false

  use HexafarmsWeb, :live_view

  import HexafarmsWeb.DashboardLive.Components

  def mount(%{"id" => greenhouse_id}, _session, socket) do
    socket =
      case Hexafarms.fetch_greenhouse_data(String.to_integer(greenhouse_id)) do
        {:ok, greenhouse_data} ->
          socket
          |> assign(:page_title, "Dashboard")
          |> assign(:greenhouse, greenhouse_data)
          |> assign_async(:weather_forecast, fn -> Hexafarms.get_area_weather_forecast("San Francisco") end)
          |> assign_async(:benches, fn -> Hexafarms.list_benches(greenhouse_id) end)
          |> assign_async(:environment_conditions, fn ->
            Hexafarms.get_greenhouse_environment_conditions(greenhouse_id)
          end)

        {:error, _reason} ->
          put_flash(socket, :error, "Greenhouse not found.")
      end

    {:ok, socket}
  end
end
