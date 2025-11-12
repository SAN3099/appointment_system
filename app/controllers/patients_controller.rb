# class PatientsController < ApplicationController
class PatientsController < BaseController  
def index
    patients = Patient.all
    render json: patients, status: :ok
  end

  def show
    patient = Patient.find(params[:id])
    render json: patient, status: :ok
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Patient not found" }, status: :not_found
  end

  def create
    patient = Patient.new(patient_params)
    if patient.save
      render json: patient, status: :created
    else
      render json: { errors: patient.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    patient = Patient.find(params[:id])
    if patient.update(patient_params)
      render json: patient, status: :ok
    else
      render json: { errors: patient.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    patient = Patient.find(params[:id])
    patient.destroy
    render json: { message: "Patient deleted" }, status: :ok
  end

  private

  def patient_params
    params.require(:patient).permit(:name, :phone, :age)
  end
end
