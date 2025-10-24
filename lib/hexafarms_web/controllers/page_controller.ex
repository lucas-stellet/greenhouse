defmodule HexafarmsWeb.PageController do
  use HexafarmsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
