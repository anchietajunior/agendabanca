class Availability < ApplicationRecord
  belongs_to :user

  validates :start_time, :end_time, presence: true
  validate :end_time_after_start_time

  scope :for_period, ->(start_time, end_time) {
    where("start_time < ? AND end_time > ?", end_time, start_time)
  }

  private

  def end_time_after_start_time
    return if end_time.blank? || start_time.blank?

    if end_time <= start_time
      errors.add(:end_time, "must be after start time")
    end
  end
end
