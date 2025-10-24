defmodule WeatherForecast.Adapter do
  @moduledoc false

  @callback get_city_forecast_bulletin(String.t()) :: {:ok, struct()} | {:error, any()}
end
