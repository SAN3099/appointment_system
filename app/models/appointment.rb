class Appointment < ApplicationRecord
  belongs_to :patient
  belongs_to :doctor
  has_many :records, as: :recordable

  validates :date,presence: true
  validates :time, presence: true


  # validates :no_overlapping_appointments_for_doctor

  # def no_overlapping_appointments_for_doctor
  #   return if date.blank? || time.blank? || doctor_id.blank?
    
  #   overlapping = Appointment.where(doctor_id: doctor_id, date: date, time: time)
  #                                        .where.not(id: id)
  #                                        .where(time: time)
                                          
  #   if overlapping.exists?
  #     errors.add(:base, "This doctor already has an appointment at the selected date and time.")
  #   end
  # end
end
