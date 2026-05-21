class Event < ApplicationRecord
  has_one_attached :image
  has_many :bookings
  has_many :events
  
  geocoded_by :location

  after_validation :geocode, if: :will_save_change_to_location?

  def attached_image_url
    Rails.application.routes.url_helpers.rails_blob_url(image, host: Rails.application.config.default_url_options[:host]) if image.attached?
  end
end
