module Appointments 
    class CreateService
        def initialize(patient:, doctor:,date:, time:, notes: nil)
            @patient = patient
            @doctor = doctor
            @date = date
            @time = time
            @notes = notes
        end

        def call
            appointment = Appointment.create!(
                patient: @patient,
                doctor: @doctor,
                date: @date,
                time: @time,
                notes: @notes
            )
            if appointment.save
                return { success: true, appointment: appointment }
            else
                return { success: false, errors: appointment.errors.full_messages }
            end
        end
    end
end



    