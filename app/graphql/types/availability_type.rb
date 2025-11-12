module Types
    class AvailabilityType < Types::BaseObject
        field :id, ID, null: false
        field :day, String, null: true
        field :start_time, String, null: true
        field :end_time, String, null: true
    end
end

