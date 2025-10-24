defmodule Hexafarms do
  @moduledoc """
  Hexafarms keeps the contexts that define your domain
  and business logic.

  Contexts are also responsible for managing your data, regardless
  if it comes from the database, an external API or others.
  """

  def get_area_weather_forecast(location) do
    WeatherForecast.get_city_forecast_bulletin(location)
  end
end
