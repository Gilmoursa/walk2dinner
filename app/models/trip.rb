# == Schema Information
#
# Table name: trips
#
#  id            :integer          not null, primary key
#  weather_id    :integer
#  restaurant_id :integer
#  user_id       :integer
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#

class Trip < ActiveRecord::Base
  belongs_to :user
  belongs_to :weather
  belongs_to :restaurant
end
