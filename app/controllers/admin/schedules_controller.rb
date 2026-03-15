class Admin::SchedulesController < ApplicationController
  before_action :require_admin
  before_action :set_doctor
  before_action :set_schedule, only: [:edit, :update, :destroy]

  def new
    @schedule = @doctor.schedules.build
  end

  def create
    @schedule = @doctor.schedules.build(schedule_params)
    if @schedule.save
      redirect_to admin_doctor_path(@doctor)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @schedule.update(schedule_params)
      redirect_to admin_doctor_path(@doctor)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @schedule.destroy
    redirect_to admin_doctor_path(@doctor)
  end

  private

  def set_doctor
    @doctor = Doctor.find(params[:doctor_id])
  end

  def set_schedule
    @schedule = @doctor.schedules.find(params[:id])
  end

  def schedule_params
    params.require(:schedule).permit(:date, :start_time, :end_time)
  end
end
