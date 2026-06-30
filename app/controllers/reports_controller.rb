class ReportsController < ApplicationController
  def index
    @reports = Report.recent
  end

  def new
    @report = Report.new
  end

  def create
    @report = Report.new(report_params)
    if @report.save
      redirect_to reports_path, notice: "Report submitted. Thank you for helping Bali traffic!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def report_params
    params.require(:report).permit(:location, :incident_type, :description, :photo)
  end
end
