module Types
  class QueryType < Types::BaseObject

    # LIST ALL DOCTORS
    field :doctors, [Types::DoctorType], null: false

    def doctors
      Doctor.all
    end

    # GET A SINGLE DOCTOR BY ID
    field :doctor, Types::DoctorType, null: true do
      argument :id, ID, required: true
    end

    def doctor(id:)
      Doctor.find(id)
    end

    # LIST ALL PATIENTS
    field :patients, [Types::PatientType], null: false

    def patients
      Patient.all
    end

    # GET A SINGLE APPOINTMENT
    field :appointment, Types::AppointmentType, null: true do
      argument :id, ID, required: true
    end

    def appointment(id:)
      Appointment.find(id)
    end
  end
end
