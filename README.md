# Walk2Dinner

A Ruby on Rails web application that generates a personalised dinner recommendation based on your location. Enter your zip code and Walk2Dinner returns a nearby restaurant, walking directions, and a live weather summary for the evening.

## Features

### User accounts
- Registration and login/logout with secure password storage (`bcrypt`)
- Editable profile: name, email, password, phone, address, city, state, and zip code

### Trip generation
- One-click dinner trip planner from your profile page
- Trips are scoped to your account; other users cannot view your trips

### Restaurant recommendations (Yelp API)
- Nearest matching restaurant returned for your zip code
- Displays name, address, phone number, cuisine type, star rating (out of 5), review snippet, and a link to the Yelp listing

### Live weather (OpenWeatherMap API)
- Temperature range (min / max °F) for the evening
- Conditions description, chance of rain, wind speed, humidity, and sunset time

### Walking directions (Google Maps)
- Embedded Google Maps iframe with walking directions from your saved address to the recommended restaurant
- Also shown on your profile page for a quick neighbourhood overview

## Requirements

- Ruby 2.2.4
- Rails 4.2.5
- PostgreSQL

## Setup

1. **Clone the repo**

   ```bash
   git clone https://github.com/Gilmoursa/walk2dinner.git
   cd walk2dinner
   ```

2. **Install dependencies**

   ```bash
   bundle install
   ```

3. **Configure environment variables**

   Copy the example env file and fill in your credentials:

   ```bash
   cp config/application.yml.example config/application.yml
   ```

   Required variables:

   | Variable | Description |
   |---|---|
   | `SECRET_KEY_BASE` | Production Rails secret (`rake secret`) |
   | `SECRET_KEY_BASE_DEVELOPMENT` | Development Rails secret |
   | `SECRET_KEY_BASE_TEST` | Test Rails secret |
   | `APPID` | OpenWeatherMap API key |
   | `CONSUMER_KEY` | Yelp API consumer key |
   | `CONSUMER_SECRET` | Yelp API consumer secret |
   | `TOKEN` | Yelp API token |
   | `TOKEN_SECRET` | Yelp API token secret |

4. **Set up the database**

   ```bash
   rake db:create db:migrate
   ```

5. **Start the server**

   ```bash
   rails server
   ```

   Visit `http://localhost:3000`.

## Running Tests

```bash
rake test
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT
