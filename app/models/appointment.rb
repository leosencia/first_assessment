class Appointment < ApplicationRecord
  belongs_to :user
  belongs_to :schedule
  enum :status, { pending: 0, completed: 1, cancelled: 2, no_show: 3 }
  validates :reason, :contact_number, presence: true
  validate :must_be_one_hour_before, on: :create

  private

  def must_be_one_hour_before
    return if schedule.nil?
    unless schedule.bookable?
      errors.add(:base, "Appointments must be booked at least 1 hour before the selected time slot")
    end
  end
end
