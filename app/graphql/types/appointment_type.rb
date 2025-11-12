module Types
    class AppointmentType < Types::BaseObject
        field :id, ID, null: false
        field :date, GraphQL::Types::ISO8601Date, null: true
        field :time, String, null: true
        field :notes, String, null: true

        field :doctor, Types::DoctorType, null: false
        field :patient, Types::PatientType, null: false
    end
end
