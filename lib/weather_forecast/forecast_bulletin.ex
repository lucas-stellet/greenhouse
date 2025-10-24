defmodule WeatherForecast.ForecastBulletin do
  defstruct [:feelslike, :temp, :country, :region, :city, :localtime, :lat, :long]

  @type t :: %__MODULE__{
          feelslike: float(),
          temp: float(),
          country: String.t(),
          region: String.t(),
          city: String.t(),
          localtime: String.t(),
          lat: float(),
          long: float()
        }

  def new(params) do
    struct!(
      __MODULE__,
      params
    )
  end
end
