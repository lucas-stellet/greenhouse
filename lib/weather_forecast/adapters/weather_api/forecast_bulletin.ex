defimpl WeatherForecast.Protocols.ForecastBulletin,
  for: WeatherForecast.Adapters.WeatherApi.ForecastBulletin do
  def feelslike(%{
        "current" => %{
          "feelslike_c" => feelslike
        }
      }),
      do: feelslike

  def temp(%{
        "current" => %{
          "temp_c" => temp
        }
      }),
      do: temp

  def country(%{
        "location" => %{
          "country" => country
        }
      }),
      do: country

  def region(%{
        "location" => %{
          "region" => region
        }
      }),
      do: region

  def city(%{
        "location" => %{
          "name" => city
        }
      }),
      do: city

  def lat(%{
        "location" => %{
          "lat" => lat
        }
      }),
      do: lat

  def long(%{
        "location" => %{
          "long" => long
        }
      }),
      do: long

  def localtime(%{
        "location" => %{
          "localtime" => localtime
        }
      }),
      do: localtime
end
