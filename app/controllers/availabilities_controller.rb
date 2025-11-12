# class AvailibilitiesContoller < ApplicationController
class AvailabilitiesController < BaseController
    before_action :set_doctor

    def index
        render json: @doctor.availabilities
    end

    def create
        availability = @doctor.availabilities.new(availability_params)
        if availability.save
            render json: availability, status: :created
        else
            render json: { errors: availability.errors.full_messages }, status: :unprocessable_entity
        end
    end

    private

    def set_doctor
        @doctor = Doctor.find(params[:doctor_id])
    end

    def availability_params
        params.require(:availability).permit(:day, :start_time, :end_time)
    end
end
