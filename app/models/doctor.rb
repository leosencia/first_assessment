class Doctor < ApplicationRecord
  has_many :schedules, dependent: :destroy
  validates :name, presence: true
end
