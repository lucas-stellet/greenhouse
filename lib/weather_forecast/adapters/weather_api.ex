defmodule WeatherForecast.Adapters.WeatherApi do
  @moduledoc false
  @behaviour WeatherForecast.Adapter

  alias WeatherForecast.Adapters.WeatherApi.ForecastBulletin

  require Logger

  @impl true
  def get_city_forecast_bulletin(city) do
    "current.json"
    |> base_api()
    |> put_params(q: city)
    |> Req.get()
    |> handle_with_response()
  end

  defp handle_with_response({:ok, %Req.Response{status: 200, body: body}}) do
    {:ok, ForecastBulletin.new!(body)}
  end

  defp handle_with_response(
         {:ok, %Req.Response{status: status_code, body: %{"error" => %{"code" => code, "message" => message}}}}
       )
       when status_code in 400..499 do
    Logger.error("WeatherApi response error: #{code} - #{message}")

    {:error, :client_error}
  end

  defp base_api(endpoint) do
    options = [
      base_url: base_url(),
      url: endpoint,
      params: [
        key: api_key()
      ]
    ]

    Req.new(options)
  end

  defp put_params(req, params) do
    Req.merge(req, params: params)
  end

  defp api_key do
    Application.get_env(:hexafarms, __MODULE__)[:api_key]
  end

  defp base_url do
    Application.get_env(:hexafarms, __MODULE__)[:base_url]
  end
end
