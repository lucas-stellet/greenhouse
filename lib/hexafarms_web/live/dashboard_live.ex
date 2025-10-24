defmodule HexafarmsWeb.DashboardLive do
  @moduledoc false

  use HexafarmsWeb, :live_view

  import HexafarmsWeb.DashboardLive.Components

  @greenhouses [
    %{
      id: 1,
      name: "Sunnyvale",
      location: "San Francisco",
      reference: "GH-001",
      location_code: "SF-SV",
      crop: "Strawberries",
      variety: "Albion",
      supervisor: "Alice Johnson",
      planting_date: ~D[2025-08-10]
    },
    %{
      id: 2,
      name: "Mountain View",
      location: "Los Angeles",
      reference: "GH-002",
      location_code: "LA-MV",
      crop: "Lettuce",
      variety: "Romaine",
      supervisor: "Bob Smith",
      planting_date: ~D[2025-07-25]
    },
    %{
      id: 3,
      name: "Palo Alto",
      location: "San Diego",
      location_code: "SD-PA",
      reference: "GH-003",
      crop: "Tomatoes",
      variety: "Cherry",
      supervisor: "Carol Davis",
      planting_date: ~D[2025-08-01]
    },
    %{
      id: 4,
      name: "Cupertino",
      location: "San Jose",
      reference: "GH-004",
      crop: "Cucumbers",
      location_code: "SJ-CU",
      variety: "English",
      supervisor: "David Wilson",
      planting_date: ~D[2025-07-30]
    }
  ]

  def mount(%{"id" => greenhouse_id}, _session, socket) do
    socket
    |> assign(:page_title, "Dashboard")
    |> assign(:greenhouse, find_greenhouse_by_id(String.to_integer(greenhouse_id)))
    |> assign_async(:weather_forecast, fn -> Hexafarms.get_area_weather_forecast("San Francisco") end)
    |> then(&{:ok, &1})
  end

  defp find_greenhouse_by_id(id) do
    Enum.find(@greenhouses, fn gh -> gh.id == id end)
  end
end
