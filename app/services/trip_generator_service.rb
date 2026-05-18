class TripGeneratorService
  def self.call(user)
    weather = Rails.cache.fetch("weather_#{user.zip}", expires_in: 30.minutes) do
      Weather.retrieve_from_api(user.zip)
    end

    restaurant = Rails.cache.fetch("restaurant_#{user.zip}", expires_in: 30.minutes) do
      Restaurant.retrieve_from_api(user.zip)
    end

    return nil if weather.nil? || restaurant.nil?

    Trip.new(user_id: user.id, weather_id: weather.id, restaurant_id: restaurant.id)
  end
end
