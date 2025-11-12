# class SlotsController < ApplicationController
class SlotsController < BaseController

    def index
        doctor = Doctor.find(params[:doctor_id])
        date = params[:date]
        slots = Appointments::SlotGeneratorService.new(doctor, date).call
        render json: { available_slots: slots }
    end
    
end