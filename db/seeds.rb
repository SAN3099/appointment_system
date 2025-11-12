# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# # Users
# user1 = User.create!(email: "doctor1@example.com", password: "password123")
# user2 = User.create!(email: "doctor2@example.com", password: "password123")

# # Doctors
# doc1 = Doctor.create!(name: "Dr. Anjali Sharma", specialization: "Dermatology", user_id: user1.id)
# doc2 = Doctor.create!(name: "Dr. Amit Verma", specialization: "Cardiology", user_id: user2.id)

# # Patients
# pat1 = Patient.create!(name: "Ravi Kumar", age: 34, phone: "9876543210")
# pat2 = Patient.create!(name: "Neha Singh", age: 29, phone: "9876500000")

doc1 = Doctor.find_or_create_by!(name: "Dr. Anjali Sharma", specialization: "Dermatology")
doc2 = Doctor.find_or_create_by!(name: "Dr. Amit Verma", specialization: "Cardiology")
pat1 = Patient.find_or_create_by!(name: "Ravi Kumar", age: 34, phone: "9876543210")
pat2 = Patient.find_or_create_by!(name: "Neha Singh", age: 29, phone: "9876500000")

# Doctor Availability
Availablity.create!(doctor_id: doc1.id, day: "Monday", start_time: "10:00", end_time: "14:00")
Availablity.create!(doctor_id: doc1.id, day: "Wednesday", start_time: "12:00", end_time: "16:00")

Availablity.create!(doctor_id: doc2.id, day: "Tuesday", start_time: "11:00", end_time: "15:00")
Availablity.create!(doctor_id: doc2.id, day: "Thursday", start_time: "09:00", end_time: "13:00")

# Appointment
Appointment.create!(
  doctor_id: doc1.id,
  patient_id: pat1.id,
  date: Date.today,
  time: "11:00",
  notes: "Initial consultation"
)
