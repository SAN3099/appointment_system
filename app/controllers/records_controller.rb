# class RecordsController < ApplicationController
class RecordsController < BaseController
    before_action :set_recordable

    def index
        render json: @recordable.records
    end

    def create
        record = @recordable.records.new(record_params)
        if recors.save
            render json: record, status: :created
        else
            render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
        end
    end

    private

    def set_recordable
        klass = params[:recordable_type].capitalize.constantize
        @recordable = klass.find(params[:recordable_id])
    end

    def record_params
        params.permit(:body, :file)
    end
end