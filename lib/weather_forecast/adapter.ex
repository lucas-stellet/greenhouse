defmodule WeatherForecast.Adapter do
  @moduledoc false
  alias WeatherForecast.ForecastBulletin

  @callback get_city_temperature(String.t()) :: {:ok, ForecastBulletin.t()} | {:error, any()}
end
