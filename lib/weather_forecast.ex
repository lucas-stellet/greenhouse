defmodule WeatherForecast do
  @moduledoc false
  def get_city_forecast_bulletin(city) when is_binary(city) do
    adapter_impl().get_city_forecast_bulletin(city)
  end

  def adapter_impl do
    Application.get_env(:hexafarms, __MODULE__)[:adapter]
  end
end
