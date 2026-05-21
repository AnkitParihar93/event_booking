class PaymentsController < ApplicationController
  before_action :authorize_user!

  def verify
    Razorpay.setup(
      ENV["RAZORPAY_KEY_ID"],
      ENV["RAZORPAY_KEY_SECRET"]
    )

    Razorpay::Utility.verify_payment_signature({
      razorpay_order_id: params[:razorpay_order_id],
      razorpay_payment_id: params[:razorpay_payment_id],
      razorpay_signature: params[:razorpay_signature]
    })

    booking = current_user.bookings.find(params[:booking_id])

    if booking.confirmed?
      return render json: {
        error: "Booking already confirmed"
      }, status: :unprocessable_entity
    end

    ActiveRecord::Base.transaction do
      event = booking.event
      if event.available_seats < booking.tickets_count
        return render json: {
          error: "Not enough seats available"
        }, status: :unprocessable_entity
      end

      event.update!(
        available_seats: event.available_seats - booking.tickets_count
      )

      booking.update!(
        status: "confirmed",
        payment_status: "paid",
        payment_id: params[:razorpay_payment_id]
      )
    end

    render json: {
      success: true,
      message: "Payment verified successfully"
    }

  rescue Razorpay::Errors::SignatureVerificationError

    render json: {
      error: "Payment verification failed"
    }, status: :unprocessable_entity

  rescue ActiveRecord::RecordNotFound

    render json: {
      error: "Booking not found"
    }, status: :not_found

  rescue => e

    render json: {
      error: e.message
    }, status: :unprocessable_entity
  end
end