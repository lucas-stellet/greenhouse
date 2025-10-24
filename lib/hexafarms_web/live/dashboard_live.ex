defmodule HexafarmsWeb.DashboardLive do
  @moduledoc false

  use HexafarmsWeb, :live_view

  import HexafarmsWeb.DashboardLive.Components

  def mount(_params, _session, socket) do
    socket
    |> assign(:page_title, "Dashboard")
    |> then(&{:ok, &1})
  end
end
