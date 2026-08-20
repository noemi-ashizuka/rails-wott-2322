require 'open-uri'

class WeatherTool < RubyLLM::Tool
  # this tells the LLM when to use the tool
  description "Get the weather for a specific location"
  # these are the attributer the tool needs in order to run the code
  param :latitude, desc: "Latitude of a specific location (eg. 35.6895)"
  param :longitude, desc: "Longitude of a specific location (eg. 139.6917)"

  def execute(latitude:, longitude:)
    # do some work
    # call a weather API
    url = "https://api.open-meteo.com/v1/forecast?latitude=#{latitude}&longitude=#{longitude}&current=temperature_2m,wind_speed_10m"
    json = URI.parse(url).read
    # return the AI a JSON with the info
    return JSON.parse(json)
  end
end
