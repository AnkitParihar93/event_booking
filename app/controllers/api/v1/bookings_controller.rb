class BookingsController < ApplicationController
  before_action :authorize_request

  def index
    bookings = @current_user.bookings.includes(:event)
    render json: bookings.map { |booking| booking_response(booking) }, status: :ok
  end

  def show
    booking = @current_user.bookings.find(params[:id])
    render json: booking_response(booking), status: :ok
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Booking not found" }, status: :not_found
  end

  def create
    event = Event.find(params[:event_id])
    booking = Bookings::Create.new(
      user: @current_user,
      event: event,
      tickets: params[:tickets].to_i
    ).call

    render json: booking_response(booking), status: :created
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Event not found" }, status: :not_found
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  def cancel
    booking = @current_user.bookings.find(params[:id])

    if booking.status == "cancelled"
      render json: { error: "Booking already cancelled" }, status: :unprocessable_entity
      return
    end

    ActiveRecord::Base.transaction do
      booking.update!(status: "cancelled")
      booking.event.update!(available_seats: booking.event.available_seats + booking.tickets_count)
    end

    render json: booking_response(booking), status: :ok
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Booking not found" }, status: :not_found
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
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
        status: booking.event.status,
        price: booking.event.price,
        image_url: booking.event.image_url,
        available_seats: booking.event.available_seats
      },
      user_id: booking.user_id,
      created_at: booking.created_at.iso8601
    }
  end
end
