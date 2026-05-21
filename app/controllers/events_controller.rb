class EventsController < ApplicationController
  
  def index
    if params[:latitude].present? && params[:longitude].present?
      @events = Event.near(
        [params[:latitude], params[:longitude]],
        1000,
        units: :km
      ).page(params[:page]).per(6)

    elsif params[:location].present?
      @events = Event.where("location ILIKE ?", "%#{params[:location]}%")
                    .page(params[:page]).per(6)

    else
      @events = Event.page(params[:page]).per(6)
    end
  end
  
  def create
    @event = Event.new(event_params)

    if @event.save
      redirect_to events_path, notice: "Event created successfully"
    else
      render :new
    end
  end

  def show
    @event = Event.find(params[:id])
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