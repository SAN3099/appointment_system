module Mutations
    class CreateAppointment < Mutations::BaseMutation
        argument :patient_id, ID, required: true
        argument :doctor_id, ID, required: true
        argument :date, GraphQL::Types::ISO8601Date, required: true
        argument :time, String, required: true
        argument :notes, String, required: false

        field :appointment, Types::AppointmentType, null: true
        field :errors, [String], null: false

        def resolve(patient_id:, doctor_id:, date:, time:, notes: nil)
            service = Appointments::CreateService.new(
                patient_id: patient_id,
                doctor_id: doctor_id,
                date: date,
                time: time,
                notes: notes
            )

            appointment = service.call

            if appointment.persisted?
                {
                    appointment: appointment,
                    errors: []
                }
            else
                {
                    appointment: nil,
                    errors: appointment.errors.full_messages
                }
            end
        end
    end
end
