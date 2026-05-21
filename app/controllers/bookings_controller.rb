class BookingsController < ApplicationController
  before_action :authorize_user!

  def index
    bookings = current_user.bookings.includes(:event)
    render json: bookings.map { |booking| booking_response(booking) }
  end

  def create
    event = Event.find(params[:event_id])

    booking = Bookings::Create.new(
      user: current_user,
      event: event,
      tickets: params[:tickets].to_i
    ).call

    redirect_to event_path(event), notice: "🎉 Booking Confirmed!"
  end

  def destroy
    booking = current_user.bookings.find(params[:id])

    ActiveRecord::Base.transaction do
      booking.event.update!(
        available_seats: booking.event.available_seats + booking.tickets_count
      )
      booking.destroy
    end

    redirect_to event_path(params[:event_id]), notice: "Booking cancelled"
  end

  private

  def booking_response(booking)
    {
      id: booking.id,
      booking_reference: booking.booking_reference,
      tickets_count: booking.tickets_count,
      total_price: booking.total_price,
      status: booking.status,
      event: {
        id: booking.event.id,
        title: booking.event.title,
        location: booking.event.location,
        price: booking.event.price,
        available_seats: booking.event.available_seats
      },
      created_at: booking.created_at
    }
  end
end