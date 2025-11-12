class Availability < ApplicationRecord
  belongs_to :doctor

  validates :day, :start_time, :end_time, presence: true
  validate :end_after_start

  private
  def end_after_start
    return if start_time.blank? || end_time.blank?
    
    if end_time <= start_time
      errors.add(:end_time, "must be after the start time")
    end
  end
end
