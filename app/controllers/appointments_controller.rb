# class AppointmentsController < ApplicationController
class AppointmentsController < BaseController
  def create
      patient = Patient.find(params[:patient_id])
      doctor = Doctor.find(params[:doctor_id])

      appointment = Appointments::CreateService.new(
        patient: patient,
        doctor: doctor,
        date: params[:date],
        time: params[:time],
        notes: params[:notes]
      ).call

      render json: {appointment: appointment}, status: :created
    rescue => e 
      render json: { error: e.message }, status: :unprocessable_entity
     
  end

  # before_action :set_appointment, only: [:show, :edit, :update, :destroy]
  # def index
  #   # eager-load patient & doctor to avoid N+1
  #   @appointments = Appointment.includes(:patient, :doctor).order(date: :asc, time: :asc)
  #   render json: @appointments.as_json(include: { patient: { only: [:id, :name] }, doctor: { only: [:id, :name, :specialization] } })
  # end

  # # GET /appointments/:id
  # def show
  #   render json: @appointment.as_json(include: { patient: { only: [:id, :name] }, doctor: { only: [:id, :name] } })
  # end

  # # POST /appointments
  # def create
  #   @appointment = Appointment.new(appointment_params)

  #   if @appointment.save
  #     render json: @appointment, status: :created
  #   else
  #     render json: { errors: @appointment.errors.full_messages }, status: :unprocessable_entity
  #   end
  # end

  # # PATCH/PUT /appointments/:id
  # def update
  #   if @appointment.update(appointment_params)
  #     render json: @appointment
  #   else
  #     render json: { errors: @appointment.errors.full_messages }, status: :unprocessable_entity
  #   end
  # end

  # # DELETE /appointments/:id
  # def destroy
  #   @appointment.destroy
  #   head :no_content
  # end

  # private

  # def set_appointment
  #   @appointment = Appointment.includes(:patient, :doctor).find(params[:id])
  # end

  # def appointment_params
  #   params.require(:appointment).permit(:patient_id, :doctor_id, :date, :time, :notes)
  # end

end
