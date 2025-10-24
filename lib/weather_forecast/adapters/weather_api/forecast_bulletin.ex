defmodule WeatherForecast.Adapters.WeatherApi.ForecastBulletin do
  @moduledoc false

  defstruct [
    :feelslike,
    :temp,
    :city,
    :humidity,
    :precip_mm
  ]

  def new!(payload) do
    struct!(__MODULE__,
      feelslike: feelslike(payload),
      temp: temp(payload),
      city: city(payload),
      humidity: humidity(payload),
      precip_mm: precip_mm(payload)
    )
  end

  def feelslike(%{"current" => %{"feelslike_c" => feelslike}}), do: feelslike

  def temp(%{"current" => %{"temp_c" => temp}}), do: temp

  def city(%{"location" => %{"name" => city}}), do: city

  def humidity(%{"current" => %{"humidity" => humidity}}), do: humidity

  def precip_mm(%{"current" => %{"precip_mm" => precip_mm}}), do: precip_mm
end
