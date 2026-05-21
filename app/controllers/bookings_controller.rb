class BookingsController < ApplicationController
  before_action :authorize_user!

 def index
  @bookings = current_user.bookings
                  .includes(:event)
                  .order(created_at: :desc)
                  .page(params[:page])
                  .per(5)

  end

  def create
    event = Event.find(params[:event_id])

    booking = Booking.create!(
      user: current_user,
      event: event,
      tickets_count: params[:tickets].to_i,
      total_price: event.price * params[:tickets].to_i,
      status: "pending"
    )

    Razorpay.setup(
      ENV["RAZORPAY_KEY_ID"],
      ENV["RAZORPAY_KEY_SECRET"]
    )
    payment = Razorpay::Order.create(
      amount: (booking.total_price * 100).to_i,
      currency: "INR",
      receipt: booking.id.to_s
    )

    booking.update!(payment_id: payment.id)

    render json: {
      booking_id: booking.id,
      razorpay_order_id: payment.id,
      amount: booking.total_price,
      key: ENV["RAZORPAY_KEY_ID"]
    }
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