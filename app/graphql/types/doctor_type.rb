module Types
    class DoctorType < Types::BaseObject
        field :id, ID, null: false
        field :name, String, null: false
        field :specialization, String, null: false

        field :appointments, [Types::AppointmentType], null: true
        field :availabilities, [Types::AvailabilityType], null: true
    end

end