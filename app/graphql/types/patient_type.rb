module Types
  class PatientType < Types::BaseObject
    field :id, ID, null: false
    field :name, String
    field :phone, String
    field :age, Integer
    field :appointments, [Types::AppointmentType], null: true
  end
end
