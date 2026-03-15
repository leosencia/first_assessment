class Schedule < ApplicationRecord
  belongs_to :doctor
  has_many :appointments, dependent: :destroy
  validates :date, :start_time, :end_time, presence: true

  def display_time
    "#{date.strftime('%b %d, %Y')} #{start_time.strftime('%I:%M %p')} - #{end_time.strftime('%I:%M %p')}"
  end

  def slot_datetime
    return nil if date.blank? || start_time.blank?
    Time.zone.local(date.year, date.month, date.day, start_time.hour, start_time.min, start_time.sec)
  end

  def bookable?
    return false if slot_datetime.blank?
    slot_datetime > 1.hour.from_now
  end
end
