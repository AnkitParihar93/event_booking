class Bookings::Create
  def initialize(user:, event:, tickets:)
    @user = user
    @event = event
    @tickets = tickets
  end

  def call
    ActiveRecord::Base.transaction do
      @event.lock!

      raise "Sold out" if @event.available_seats < @tickets

      existing_booking = Booking.find_by(user_id: @user.id, event_id: @event.id)

      if existing_booking
        update_booking(existing_booking)
      else
        create_booking
      end
    end
  end

  private

  def create_booking
    booking = Booking.create!(
      user: @user,
      event: @event,
      tickets_count: @tickets,
      total_price: @tickets * @event.price,
      booking_reference: generate_reference,
      status: "confirmed"
    )

    @event.update!(
      available_seats: @event.available_seats - @tickets
    )

    booking
  end

  def update_booking(booking)
    old_tickets = booking.tickets_count
    new_tickets = old_tickets + @tickets
    seat_difference = @tickets

    raise "Sold out" if @event.available_seats < seat_difference

    booking.update!(
      tickets_count: new_tickets,
      total_price: new_tickets * @event.price,
      status: "confirmed",
      updated_at: Time.current
    )

    @event.update!(
      available_seats: @event.available_seats - seat_difference
    )

    booking
  end

  def generate_reference
    "BK-#{SecureRandom.hex(4).upcase}"
  end
end