# app/controllers/rooms_controller.rb
class RoomsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Saare available rooms dikhayein
    @rooms = Room.all
  end

  def show
    # Selected room ko dikhayein
    @room = Room.find(params[:id])
  end

  def new
    # Naya room create karne ke liye form banayein
    @room = Room.new
  end

  def create
    # Form submission se naya room create karein
    @room = Room.new(room_params)
    if @room.save
      redirect_to @room, notice: 'Room was successfully created.'
    else
      render :new
    end
  end

  private

  def room_params
    # Security: Koi bhi parameters ki zaroorat nahi hai, kyunki room mein abhi sirf timestamps hain
    params.fetch(:room, {}).permit()
  end
end