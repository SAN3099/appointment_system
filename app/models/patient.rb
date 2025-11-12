class Patient < ApplicationRecord
    has_many :appointments, dependent: :destroy
    validates :name, presence: true
    validates :phone, presence: true, length: {minimum: 7}
    validates :age, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
    has_many :records, as: :recordable
end
