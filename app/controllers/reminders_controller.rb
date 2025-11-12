# class RemindersController < ApplicationController
class RemindersController < BaseController
    def create
        appointment = Appointment.find(params[:appointment_id])
        AppointmentReminderJob.perform_later(appointment.id)
        render json: { message: 'Reminder scheduled successfully' }, status: :ok
    end
end
