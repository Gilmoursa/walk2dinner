# == Schema Information
#
# Table name: restaurants
#
#  id         :integer          not null, primary key
#  name       :string
#  address    :string
#  city       :string
#  state      :string
#  zip        :string
#  phone      :string
#  cuisine    :string
#  image_url  :string
#  rating     :string
#  snippet    :string
#  url        :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class Restaurant < ActiveRecord::Base
  belongs_to :trip

  def self.retrieve_from_api(zip_code)
    result = Yelp.client.search(zip_code, { term: 'food' }).businesses.sample(1).first

    phone = result.phone.dup
    phone.insert(3, '-').insert(7, '-')

    Restaurant.create(
      name:      result.name,
      address:   result.location.address.first,
      city:      result.location.city,
      state:     result.location.state_code,
      zip:       result.location.postal_code,
      phone:     phone,
      cuisine:   result.categories.flatten.first,
      url:       result.url,
      rating:    result.rating,
      image_url: result.image_url,
      snippet:   result.snippet_text
    )
  rescue StandardError => e
    Rails.logger.error("Restaurant API error for zip #{zip_code}: #{e.message}")
    nil
  end
end
