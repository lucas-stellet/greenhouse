defprotocol WeatherForecast.Protocols.ForecastBulletin do
  @spec feelslike(t) :: float()
  def feelslike(payload)

  @spec temp(t) :: float()
  def temp(payload)

  @spec country(t) :: String.t()
  def country(payload)

  @spec region(t) :: String.t()
  def region(payload)

  @spec city(t) :: String.t()
  def city(payload)

  @spec localtime(t) :: String.t()
  def localtime(payload)

  @spec lat(t) :: float()
  def lat(payload)

  @spec long(t) :: float()
  def long(payload)
end
