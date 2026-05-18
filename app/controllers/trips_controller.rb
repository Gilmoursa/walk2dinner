class TripsController < ApplicationController
  before_action :require_login, only: [:show, :create]

  def create
    @trip = TripGeneratorService.call(current_user)

    if @trip && @trip.save
      redirect_to trip_path(@trip.id)
    else
      flash[:alert] = "Sorry, your trip could not be created. Please try again."
      redirect_to current_user
    end
  end

  def show
    @trip = current_user.trips.includes(:weather, :restaurant).find_by_id(params[:id])

    if @trip.nil?
      flash[:notice] = "Trip was not found or does not belong to you."
      redirect_to current_user
      return
    end

    @restaurant = @trip.restaurant
    @weather    = @trip.weather
  end
end
