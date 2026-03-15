class DoctorsController < ApplicationController
  def index
    @doctors = Doctor.includes(schedules: :appointments).all
  end
end
