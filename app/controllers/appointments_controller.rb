class AppointmentsController < ApplicationController
  before_action :require_login
  before_action :require_patient

  def index
    @appointments = current_user.appointments.includes(schedule: :doctor).order(created_at: :desc)
  end

  def show
    @appointment = current_user.appointments.find(params[:id])
  end

  def new
    @schedule = Schedule.find(params[:schedule_id])
    @appointment = Appointment.new
  end

  def create
    @schedule = Schedule.find(params[:appointment][:schedule_id])
    @appointment = current_user.appointments.build(appointment_params)
    @appointment.schedule = @schedule
    if @appointment.save
      redirect_to @appointment
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @appointment = current_user.appointments.find(params[:id])
    if @appointment.schedule.bookable?
      @appointment.cancelled!
      redirect_to appointments_path
    else
      flash[:danger] = "Cannot cancel within 1 hour of the appointment time."
      redirect_to appointments_path
    end
  end

  private

  def appointment_params
    params.require(:appointment).permit(:reason, :contact_number, :schedule_id)
  end
end
