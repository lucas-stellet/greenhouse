defmodule WeatherForecast do
  def get_city_temperature(city) when is_binary(city) do
    adapter_impl().get_city_temperature(city)
  end

  def adapter_impl do
    Application.get_env(:hexafarms, __MODULE__)[:adapter]
  end
end
