defmodule HexafarmsWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use HexafarmsWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <main class="min-h-screen">
      <.flash_group flash={@flash} />

      <.topbar />

      <div class="p-4 lg:p-8">
        {render_slot(@inner_block)}
      </div>
    </main>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title="We can't find the internet"
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        Attempting to reconnect
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title="Something went wrong!"
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        Attempting to reconnect
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="relative flex flex-row items-center border-2 rounded-full card border-base-300 bg-base-300">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 transition-[left]" />

      <button
        class="flex w-1/3 p-2 cursor-pointer"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="opacity-75 size-4 hover:opacity-100" />
      </button>

      <button
        class="flex w-1/3 p-2 cursor-pointer"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="opacity-75 size-4 hover:opacity-100" />
      </button>

      <button
        class="flex w-1/3 p-2 cursor-pointer"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="opacity-75 size-4 hover:opacity-100" />
      </button>
    </div>
    """
  end

  def topbar(assigns) do
    ~H"""
    <header class="sticky top-0 z-50 border-b-2 shadow-md navbar bg-base-100 border-success/20">
      <!-- Left Section - Mobile Menu + Logo -->
      <div class="gap-2 navbar-start">
        
    <!-- Logo and Brand -->
        <a
          href="#"
          class="text-xl font-bold transition-colors btn btn-ghost text-success hover:text-success-focus group"
        >
          <svg
            class="w-8 h-8 group-hover:rotate-[360deg] transition-transform duration-500 ease-in-out"
            viewBox="0 0 24 24"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8z"
              fill="currentColor"
            />
            <path d="M12 6v6l4 2" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
          </svg>
          <span class="hidden sm:inline">GreenHouse Monitor</span>
        </a>
      </div>
      
    <!-- Right Section - Actions and User -->
      <div class="gap-2 navbar-end">
        <!-- User Avatar with Dropdown -->
        <div class="dropdown dropdown-end">
          <label
            tabindex="0"
            class="transition-transform duration-200 btn btn-ghost btn-circle avatar hover:scale-110"
          >
            <div class="flex items-center justify-center w-10 font-bold rounded-full bg-success text-success-content">
              <div class="avatar placeholder mt-1.5">
                <span class="text-sm font-bold">LS</span>
              </div>
            </div>
          </label>

          <ul
            tabindex="0"
            class="menu menu-sm dropdown-content mt-3 z-[1] p-2 shadow-lg bg-base-100 rounded-box w-52 border border-base-300"
          >
            <li class="menu-title">
              <span class="text-sm font-semibold">User</span>
            </li>
            <li>
              <a href="#" class="hover:bg-success/10">
                <svg
                  xmlns="http://www.w3.org/2000/svg"
                  class="w-4 h-4"
                  fill="none"
                  viewBox="0 0 24 24"
                  stroke="currentColor"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"
                  />
                </svg>
                Profile
              </a>
            </li>
            <li>
              <a href="#" class="hover:bg-success/10">
                <svg
                  xmlns="http://www.w3.org/2000/svg"
                  class="w-4 h-4"
                  fill="none"
                  viewBox="0 0 24 24"
                  stroke="currentColor"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"
                  />
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"
                  />
                </svg>
                Settings
              </a>
            </li>
            <div class="my-1 divider"></div>
            <li>
              <a
                href="#"
                data-method="delete"
                class="hover:bg-error/10 text-error hover:text-error"
              >
                <svg
                  xmlns="http://www.w3.org/2000/svg"
                  class="w-4 h-4"
                  fill="none"
                  viewBox="0 0 24 24"
                  stroke="currentColor"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"
                  />
                </svg>
                Logout
              </a>
            </li>
          </ul>
        </div>
      </div>
    </header>
    """
  end

  attr :id, :string, required: true
  attr :loading, :boolean, default: false
  slot :title, required: true, doc: "the title of the section"
  slot :action, doc: "the action button for the section"
  slot :inner_block

  def section(%{loading: true} = assigns) do
    ~H"""
    <section
      id={@id}
      class="p-4 my-4 lg:p-6"
    >
      <h3 class="flex items-center gap-3 mb-6 text-2xl font-bold text-gray-800">
        <div class="bg-gray-200 rounded w-7 h-7 animate-pulse"></div>
        <div class="w-48 bg-gray-200 rounded h-7 animate-pulse"></div>
      </h3>

      {render_slot(@inner_block)}
    </section>
    """
  end

  def section(assigns) do
    ~H"""
    <section
      id={@id}
      class="p-4 my-4 lg:p-6"
    >
      <div class="flex items-center justify-between mb-6">
        <h3 class="flex items-center gap-3 text-2xl font-bold text-gray-800">
          <.section_icon id={@id} />

          {render_slot(@title)}
        </h3>

        <div>{render_slot(@action)}</div>
      </div>

      {render_slot(@inner_block)}
    </section>
    """
  end

  attr :id, :string, required: true

  def section_icon(%{id: "environmental-conditions"} = assigns) do
    ~H"""
    <.icon name="hero-cube-transparent" class="h-7 w-7 text-success" />
    """
  end

  def section_icon(%{id: "general-information"} = assigns) do
    ~H"""
    <.icon name="hero-book-open" class="h-7 w-7 text-success" />
    """
  end

  def section_icon(%{id: "growing-benches"} = assigns) do
    ~H"""
    <.icon name="hero-chart-bar" class="h-7 w-7 text-success" />
    """
  end

  def section_icon(%{id: "area-weather-forecast"} = assigns) do
    ~H"""
    <.icon name="hero-sun" class="h-7 w-7 text-success" />
    """
  end
end
