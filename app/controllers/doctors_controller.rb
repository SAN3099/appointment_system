
# class DoctorsController < ApplicationController
class DoctorsController < BaseController
  def index
    doctors = Doctor.all
    render json: doctors, status: :ok
  end

  def show
    doctor = Doctor.find_by(id: params[:id])
    if doctor
      render json: doctor, status: :ok
    else
      render json: { error: "Doctor not found" }, status: :not_found
    end
  end

  def create
    doctor = Doctor.new(doctor_params)
    if doctor.save
      render json: doctor, status: :created
    else
      render json: { errors: doctor.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def doctor_params
    params.require(:doctor).permit(:name, :specialization, :user_id)
  end
end