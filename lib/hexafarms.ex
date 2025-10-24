defmodule Hexafarms do
  @moduledoc """
  Hexafarms keeps the contexts that define your domain
  and business logic.

  Contexts are also responsible for managing your data, regardless
  if it comes from the database, an external API or others.
  """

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
    case WeatherForecast.get_city_forecast_bulletin(location) do
      {:ok, forecast_bulletin} ->
        {:ok, %{weather_forecast: forecast_bulletin}}

      {:error, _reason} ->
        {:error, "Failed to fetch weather forecast"}
    end
  end
end
