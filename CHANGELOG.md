# Changelog

## [Unreleased]

### Security
- Removed hardcoded `secret_key_base` values from `config/secrets.yml`; all environments now read from `ENV` variables
- Scoped `trips#show` to the current user so trips cannot be accessed by other authenticated users
- Added `before_action :require_login` to `trips#show` and `trips#create`

### Bug Fixes
- Fixed inverted `has_one` associations on `Trip` model (changed to `belongs_to :weather` and `belongs_to :restaurant` to match the foreign-key layout in the schema)
- Added missing `user_id` column to the `trips` table; `TripGeneratorService` now persists the association correctly
- Fixed email validation regex (`/@/` accepted any string containing `@`); now uses `URI::MailTo::EMAIL_REGEXP`
- `TripGeneratorService` now returns `nil` and the controller surfaces a flash message if either API call fails, rather than raising an unhandled exception

### Performance
- Replaced three separate queries in `trips#show` with a single `includes(:weather, :restaurant)` eager load, eliminating N+1 queries
- Added database indexes on `trips.user_id`, `trips.restaurant_id`, and `trips.weather_id`
- Added 30-minute `Rails.cache` wrapping of Yelp and OpenWeatherMap API calls in `TripGeneratorService` to reduce external HTTP requests for repeated zip codes

### Code Quality
- Removed `require 'pry'` and `require 'open_weather'` from `weather.rb`; `open_weather` is now loaded via `config/initializers/open_weather.rb`
- Added `rescue StandardError` blocks to `Weather.retrieve_from_api` and `Restaurant.retrieve_from_api` with structured error logging
- Expanded README with setup instructions, required environment variables, and test instructions
- Added `CONTRIBUTING.md`

## [0.1.0] - 2015-12-22

- Initial release: restaurant recommendations, weather data, and walking directions by zip code
