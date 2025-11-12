class Doctor < ApplicationRecord
    belongs_to :user
    has_many :appointments, dependent: :destroy
    validates :name, presence: true
    validates :specialization, presence: true

    has_many :records, as: :recordable

    has_many :availabilities, dependent: :destroy
end
