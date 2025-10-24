defmodule Hexafarms do
  @moduledoc """
  Hexafarms keeps the contexts that define your domain
  and business logic.

  Contexts are also responsible for managing your data, regardless
  if it comes from the database, an external API or others.
  """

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

  def fetch_greenhouse_data(greenhouse_id) do
    greenhouse = Enum.find(@greenhouses, fn gh -> gh.id == greenhouse_id end)

    Process.sleep(1000)

    if greenhouse do
      {:ok, greenhouse}
    else
      {:error, "Greenhouse not found"}
    end
  end

  @type weather_forecast :: %{
          location: String.t(),
          humidity: pos_integer(),
          precipation: pos_integer(),
          temperature: pos_integer(),
          feels_like: pos_integer()
        }

  @spec get_area_weather_forecast(String.t()) ::
          {:ok, weather_forecast()} | {:error, String.t()}
  def get_area_weather_forecast(location) do
    Process.sleep(3000)

    case WeatherForecast.get_city_forecast_bulletin(location) do
      {:ok, forecast_bulletin} ->
        {:ok, %{weather_forecast: forecast_bulletin}}

      {:error, _reason} ->
        {:error, "Failed to fetch weather forecast"}
    end
  end

  def list_benches(_greenhouse_id) do
    Process.sleep(2000)

    {:ok,
     %{
       benches: [
         %{
           reference: "Bench A1",
           plants_active: 120,
           growth_status: "Healthy",
           soil_moisture: 75
         },
         %{
           reference: "Bench B2",
           plants_active: 95,
           growth_status: "Moderate",
           soil_moisture: 60
         }
       ]
     }}
  end

  def get_greenhouse_environment_conditions(_greenhouse_id) do
    Process.sleep(1000)

    {:ok, %{environment_conditions: %{temperature: 24.5, humidity: 60, co2_levels: 400, soil_moisture: 72}}}
  end
end
