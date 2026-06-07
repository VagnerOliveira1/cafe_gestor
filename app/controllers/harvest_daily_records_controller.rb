class HarvestDailyRecordsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_harvest
  before_action :set_record, only: %i[edit update destroy]

  def index
    @records = @harvest.harvest_daily_records
                       .includes(:collaborator)
                       .ordered

    @summary_by_collaborator = @harvest.records_by_collaborator
    @collaborators            = current_user.collaborators.active.ordered
  end

  def new
    @record = @harvest.harvest_daily_records.build(worked_on: Date.today)
    @collaborators = current_user.collaborators.active.ordered
  end

  def create
    @record = @harvest.harvest_daily_records.build(record_params)

    if @record.save
      redirect_to farm_plot_harvest_harvest_daily_records_path(@harvest.plot.farm, @harvest.plot, @harvest),
                  notice: "Registro salvo com sucesso."
    else
      @collaborators = current_user.collaborators.active.ordered
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @collaborators = current_user.collaborators.active.ordered
  end

  def update
    if @record.update(record_params)
      redirect_to farm_plot_harvest_harvest_daily_records_path(@harvest.plot.farm, @harvest.plot, @harvest),
                  notice: "Registro atualizado com sucesso."
    else
      @collaborators = current_user.collaborators.active.ordered
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @record.destroy
    redirect_to farm_plot_harvest_harvest_daily_records_path(@harvest.plot.farm, @harvest.plot, @harvest),
                notice: "Registro removido."
  end

  private

  def set_harvest
    farm     = current_user.farms.find(params[:farm_id])
    plot     = farm.plots.find(params[:plot_id])
    @harvest = plot.harvests.find(params[:harvest_id])
  end

  def set_record
    @record = @harvest.harvest_daily_records.find(params[:id])
  end

  def record_params
    params.require(:harvest_daily_record).permit(:collaborator_id, :worked_on, :baskets, :liters)
  end
end
