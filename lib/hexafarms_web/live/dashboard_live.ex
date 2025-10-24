defmodule HexafarmsWeb.DashboardLive do
  @moduledoc false

  use HexafarmsWeb, :live_view

  import HexafarmsWeb.DashboardLive.Components

  def mount(%{"id" => greenhouse_id}, _session, socket) do
    socket
    |> assign(:page_title, "Dashboard")
    |> assign(:greenhouse, %{
      id: greenhouse_id,
      name: "Sunnyvale",
      location: "San Francisco",
      location_code: "NW-Section-3",
      reference: "GH-001",
      crop: "Strawberries",
      variety: "Albion",
      supervisor: "Alice Johnson",
      planting_date: ~D[2025-08-10]
    })
    |> then(&{:ok, &1})
  end
end
