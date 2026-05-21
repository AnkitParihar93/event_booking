class EventsController < ApplicationController
  before_action :authorize_request, only: [:create]

  def index
    @events = Event.all.order(created_at: :desc)
  end

  def show
    @event = Event.find(params[:id])
  end

  def new
    @event = Event.new
  end

  def create
    @event = Event.new(event_params)

    if @event.save
      redirect_to events_path, notice: "Event created successfully"
    else
      render :new
    end
  end

  private

  def event_params
    params.require(:event).permit(
      :title,
      :description,
      :location,
      :starts_at,
      :ends_at,
      :total_seats,
      :available_seats,
      :price,
      :status,
      :image
    )
  end
end