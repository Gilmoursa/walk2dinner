# == Schema Information
#
# Table name: weathers
#
#  id          :integer          not null, primary key
#  temp_min    :integer
#  temp_max    :integer
#  description :string
#  icon        :string
#  rain_chance :integer
#  sunset      :integer
#  wind_speed  :integer
#  humidity    :integer
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

class Weather < ActiveRecord::Base
  belongs_to :trip

  def self.retrieve_from_api(zip_code)
    options = { APPID: ENV['APPID'] }
    weather = OpenWeather::Current.zip("#{zip_code},US", options)

    min_kelvin = weather['main']['temp_min']
    temp_min   = (min_kelvin * (9 / 5.0) - 459.67).round

    max_kelvin = weather['main']['temp_max']
    temp_max   = (max_kelvin * (9 / 5.0) - 459.67).round

    Weather.create(
      temp_min:    temp_min,
      temp_max:    temp_max,
      description: weather['weather'][0]['description'],
      icon:        weather['weather'][0]['icon'],
      rain_chance: weather['clouds']['all'],
      sunset:      weather['sys']['sunset'],
      wind_speed:  weather['wind']['speed'].round,
      humidity:    weather['main']['humidity']
    )
  rescue StandardError => e
    Rails.logger.error("Weather API error for zip #{zip_code}: #{e.message}")
    nil
  end
end
