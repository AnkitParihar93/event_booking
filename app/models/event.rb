class Event < ApplicationRecord
  has_one_attached :image
  has_many :bookings
  has_many :events

  def attached_image_url
    Rails.application.routes.url_helpers.rails_blob_url(image, host: Rails.application.config.default_url_options[:host]) if image.attached?
  end
end
