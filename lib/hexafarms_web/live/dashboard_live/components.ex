defmodule HexafarmsWeb.DashboardLive.Components do
  @moduledoc false
  use HexafarmsWeb, :html

  attr :title, :string, default: ""
  attr :measurement, :string, default: ""
  attr :unit, :string, default: ""
  attr :loading, :boolean, default: false
  slot :icon

  def stats_card(%{loading: true} = assigns) do
    ~H"""
    <div class="transition-shadow bg-white shadow-lg stat rounded-2xl">
      <div class="stat-figure">
        <div class="w-10 h-10 bg-gray-200 rounded-full animate-pulse"></div>
      </div>
      <div class="mb-2 font-medium text-gray-600 stat-title">
        <div class="w-24 h-4 bg-gray-200 rounded animate-pulse"></div>
      </div>
      <div class="text-3xl text-gray-800 stat-value">
        <div class="w-32 h-8 bg-gray-200 rounded animate-pulse"></div>
      </div>
    </div>
    """
  end

  def stats_card(assigns) do
    ~H"""
    <div class="transition-shadow bg-white shadow-lg stat rounded-2xl hover:shadow-xl fade-in fade-in-delay-1">
      {render_slot(@icon)}

      <div class="font-medium text-gray-600 stat-title">{@title}</div>
      <div class="text-3xl text-gray-800 stat-value">
        <span>{@measurement}</span><span class="text-2xl">{@unit}</span>
      </div>
    </div>
    """
  end

  def temperature_gauge_icon(assigns) do
    ~H"""
    <div class="stat-figure text-rose-500">
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="w-10 h-10 cursor-pointer stat-icon"
        viewBox="0 0 24 24"
        fill="currentColor"
      >
        <path d="M12 2C11.4477 2 11 2.44772 11 3V15.1707C10.0749 15.5825 9.4 16.5135 9.4 17.6C9.4 19.0359 10.5641 20.2 12 20.2C13.4359 20.2 14.6 19.0359 14.6 17.6C14.6 16.5135 13.9251 15.5825 13 15.1707V3C13 2.44772 12.5523 2 12 2ZM8 3C8 1.34315 9.34315 0 11 0H13C14.6569 0 16 1.34315 16 3V13.874C17.1956 15.0659 18 16.7421 18 18.6C18 21.5928 15.5928 24 12.6 24H11.4C8.40721 24 6 21.5928 6 18.6C6 16.7421 6.80437 15.0659 8 13.874V3Z" />
      </svg>
    </div>
    """
  end

  def feels_like_gauge_icon(assigns) do
    ~H"""
    <div class="text-blue-500 stat-figure">
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="w-10 h-10 cursor-pointer stat-icon"
        viewBox="0 0 24 24"
        fill="currentColor"
      >
        <path d="M12 2C11.4477 2 11 2.44772 11 3V15.1707C10.0749 15.5825 9.4 16.5135 9.4 17.6C9.4 19.0359 10.5641 20.2 12 20.2C13.4359 20.2 14.6 19.0359 14.6 17.6C14.6 16.5135 13.9251 15.5825 13 15.1707V3C13 2.44772 12.5523 2 12 2ZM8 3C8 1.34315 9.34315 0 11 0H13C14.6569 0 16 1.34315 16 3V13.874C17.1956 15.0659 18 16.7421 18 18.6C18 21.5928 15.5928 24 12.6 24H11.4C8.40721 24 6 21.5928 6 18.6C6 16.7421 6.80437 15.0659 8 13.874V3Z" />
      </svg>
    </div>
    """
  end

  def humidity_gauge_icon(assigns) do
    ~H"""
    <div class="stat-figure text-cyan-500">
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="w-10 h-10 cursor-pointer stat-icon"
        viewBox="0 0 24 24"
        fill="currentColor"
      >
        <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z" />
      </svg>
    </div>
    """
  end

  def co2_gauge_icon(assigns) do
    ~H"""
    <div class="text-purple-500 stat-figure">
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="w-10 h-10 cursor-pointer stat-icon"
        viewBox="0 0 24 24"
        fill="currentColor"
      >
        <path d="M17 7h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5zm-6 8H7c-1.71 0-3.1-1.39-3.1-3.1s1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-2z" />
      </svg>
    </div>
    """
  end

  def soil_moisture_gauge_icon(assigns) do
    ~H"""
    <div class="stat-figure text-amber-600">
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="w-10 h-10 cursor-pointer stat-icon"
        viewBox="0 0 24 24"
        fill="currentColor"
      >
        <path d="M19 21H5c-1.1 0-2-.9-2-2V5c0-1.1.9-2 2-2h14c1.1 0 2 .9 2 2v14c0 1.1-.9 2-2 2zM5 5v14h14V5H5zm2 12h10v-2H7v2zm0-4h10v-2H7v2zm0-4h10V7H7v2z" />
      </svg>
    </div>
    """
  end

  def precipitation_gauge_icon(assigns) do
    ~H"""
    <div class="text-blue-500 stat-figure">
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="w-10 h-10 cursor-pointer stat-icon"
        viewBox="0 0 24 24"
        fill="none"
        stroke="currentColor"
        stroke-width="2"
        stroke-linecap="round"
        stroke-linejoin="round"
      >
        <path d="M18 10h-1.26A8 8 0 1 0 9 20h9a5 5 0 0 0 0-10z" />
        <line x1="7" y1="19" x2="7" y2="22" />
        <line x1="11" y1="19" x2="11" y2="22" />
        <line x1="15" y1="19" x2="15" y2="22" />
      </svg>
    </div>
    """
  end

  attr :reference, :string, default: ""
  attr :value, :string, default: ""
  attr :metadata_key, :string, default: ""
  attr :metadata_value, :string, default: ""
  attr :loading, :boolean, default: false

  def greenhouse_info_card(%{loading: true} = assigns) do
    ~H"""
    <div class="p-4 rounded-lg border-cyan-200 bg-cyan-100">
      <div class="mb-1 text-sm font-medium text-gray-600">
        <div class="w-20 h-3 bg-cyan-300 rounded animate-pulse"></div>
      </div>
      <div class="text-xl font-bold text-gray-800">
        <div class="w-32 h-6 bg-cyan-300 rounded animate-pulse"></div>
      </div>
      <div class="mt-1 text-sm text-gray-500">
        <div class="w-40 h-3 bg-cyan-300 rounded animate-pulse"></div>
      </div>
    </div>
    """
  end

  def greenhouse_info_card(assigns) do
    ~H"""
    <div class="p-4 rounded-lg border-cyan-200 bg-cyan-100">
      <div class="mb-1 text-sm font-medium text-gray-600">{@reference}</div>
      <div class="text-xl font-bold text-gray-800">{@value}</div>
      <div class="mt-1 text-sm text-gray-500">
        {@metadata_key}: <span data-info={@metadata_key} class="font-medium">{@metadata_value}</span>
      </div>
    </div>
    """
  end

  attr :reference, :string, default: ""
  attr :plants_active, :integer, default: 0
  attr :growth_status, :string, default: ""
  attr :soil_moisture, :string, default: ""
  attr :loading, :boolean, default: false

  def bench_card(%{loading: true} = assigns) do
    ~H"""
    <div class="p-5 transition-all bg-white border-l-4 border-green-200 shadow-md bench-card rounded-xl">
      <div class="flex items-start justify-between mb-3">
        <div class="w-full">
          <div class="w-24 h-6 mb-2 bg-gray-200 rounded animate-pulse"></div>
          <div class="w-32 h-4 bg-gray-200 rounded animate-pulse"></div>
        </div>
      </div>
      <div class="space-y-2">
        <div class="flex items-center justify-between text-sm">
          <div class="w-24 h-4 bg-gray-200 rounded animate-pulse"></div>
          <div class="w-16 h-4 bg-gray-200 rounded animate-pulse"></div>
        </div>
        <div class="flex items-center justify-between text-sm">
          <div class="w-24 h-4 bg-gray-200 rounded animate-pulse"></div>
          <div class="w-16 h-4 bg-gray-200 rounded animate-pulse"></div>
        </div>
      </div>
      <div class="w-full h-2 mt-3 bg-gray-200 rounded animate-pulse"></div>
    </div>
    """
  end

  def bench_card(assigns) do
    ~H"""
    <div class="p-5 transition-all bg-white border-l-4 border-green-200 shadow-md bench-card rounded-xl hover:shadow-lg">
      <div class="flex items-start justify-between mb-3">
        <div>
          <h4 class="text-xl font-bold text-gray-800">
            {@reference}
          </h4>
          <p class="text-sm text-gray-500">{@plants_active} plants active</p>
        </div>
      </div>
      <div class="space-y-2">
        <div class="flex items-center justify-between text-sm">
          <span class="text-gray-600">Growth Status</span>
          <span class="font-semibold text-green-600">{@growth_status}</span>
        </div>
        <div class="flex items-center justify-between text-sm">
          <span class="text-gray-600">Soil Moisture</span>
          <span class="font-semibold text-cyan-600">{@soil_moisture}</span>
        </div>
      </div>
      <progress class="w-full h-2 mt-3 progress progress-success" value="95" max="100"></progress>
    </div>
    """
  end
end
