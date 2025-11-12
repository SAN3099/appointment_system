class AppointmentReminderJob < ApplicationJob
  queue_as :default

  def perform(appointment_id)
    # Do something later
    appointment = Appointment.find(appointment_id)
    patient = appointment.patient
    doctor = appointment.doctor

    Rails.logger.info "⏰ Reminder: Appointment for #{patient.name} with Dr. #{doctor.name} at #{appointment.time} on #{appointment.date}"
  end
end
