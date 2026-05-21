class Booking < ApplicationRecord
  before_create :generate_booking_reference
  belongs_to :user
  belongs_to :event
  validates :user_id, uniqueness: { scope: :event_id, message: "can only book each event once" }

   enum :status, {
    pending: "pending",
    confirmed: "confirmed",
    cancelled: "cancelled",
    failed: "failed"
  }

  private

  def generate_booking_reference
    self.booking_reference = "BK#{SecureRandom.hex(5).upcase}"
  end
end
