defmodule HexafarmsWeb.DashboardLive do
  @moduledoc false

  use HexafarmsWeb, :live_view

  import HexafarmsWeb.DashboardLive.Components

  alias Phoenix.LiveView.AsyncResult

  def mount(%{"id" => id}, _session, socket) do
    greenhouse_id = String.to_integer(id)

    socket
    |> assign(:page_title, "Dashboard")
    |> assign(:greenhouse, AsyncResult.loading())
    |> start_async(:fetch_greenhouse, fn -> Hexafarms.fetch_greenhouse_data(greenhouse_id) end)
    |> then(&{:ok, &1})
  end

  def handle_async(:fetch_greenhouse, {:ok, {:ok, fetched_greenhouse}}, socket) do
    greenhouse = socket.assigns.greenhouse

    socket
    |> assign(:greenhouse, AsyncResult.ok(greenhouse, fetched_greenhouse))
    |> assign_async(:weather_forecast, fn -> Hexafarms.get_area_weather_forecast("San Francisco") end)
    |> assign_async(:benches, fn -> Hexafarms.list_benches(fetched_greenhouse.id) end)
    |> assign_async(:environment_conditions, fn ->
      Hexafarms.get_greenhouse_environment_conditions(fetched_greenhouse.id)
    end)
    |> then(&{:noreply, &1})
  end

  def handle_async(:fetch_greenhouse, {:error, {:error, reason}}, socket) do
    greenhouse = socket.assigns.greenhouse

    {:noreply, assign(socket, :greenhouse, AsyncResult.failed(greenhouse, {:exit, reason}))}
  end

  def handle_async(:fetch_weather_forecast, {:ok, {:ok, %{weather_forecast: fetched_weather_forecast}}}, socket) do
    weather_forecast = socket.assigns.weather_forecast

    socket
    |> assign(:weather_forecast, AsyncResult.ok(weather_forecast, fetched_weather_forecast))
    |> then(&{:noreply, &1})
  end

  def handle_event("sync_weather_forecast", _params, socket) do
    greenhouse = socket.assigns.greenhouse.result

    socket
    |> assign(:weather_forecast, AsyncResult.loading())
    |> start_async(:fetch_weather_forecast, fn -> Hexafarms.get_area_weather_forecast(greenhouse.location) end)
    |> then(&{:noreply, &1})
  end
end
