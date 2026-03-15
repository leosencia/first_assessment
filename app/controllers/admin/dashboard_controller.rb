class Admin::DashboardController < ApplicationController
  before_action :require_admin

  def index
    @todays_appointments = Appointment.includes(schedule: :doctor, user: [])
                                       .joins(:schedule)
                                       .where(schedules: { date: Date.current })
                                       .order("schedules.start_time")
    @upcoming_appointments = Appointment.includes(schedule: :doctor, user: [])
                                         .joins(:schedule)
                                         .where("schedules.date > ?", Date.current)
                                         .order("schedules.date, schedules.start_time")
                                         .limit(20)
  end
end
