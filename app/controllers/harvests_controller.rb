class HarvestsController < ApplicationController
  before_action :set_farm
  before_action :set_plot
  before_action :set_harvest, only: %i[
    show
    edit
    update
    destroy
  ]

  def index
    @harvests = @plot.harvests.recent
  end

  def show
  end

  def new
    @harvest = @plot.harvests.build(
      harvested_on: Date.current,
      crop_year: Date.current.year
    )
  end

  def create
    @harvest = @plot.harvests.build(harvest_params)

    if @harvest.save
      redirect_to [@farm, @plot, @harvest],
                  notice: "Colheita registrada com sucesso."
    else
      render :new,
             status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @harvest.update(harvest_params)
      redirect_to [@farm, @plot, @harvest],
                  notice: "Colheita atualizada com sucesso."
    else
      render :edit,
             status: :unprocessable_entity
    end
  end

  def destroy
    @harvest.destroy

    redirect_to farm_plot_harvests_path(@farm, @plot),
                notice: "Colheita removida com sucesso."
  end

  private

  def set_farm
    @farm = current_user.farms.find(params[:farm_id])
  end

  def set_plot
    @plot = @farm.plots.find(params[:plot_id])
  end

  def set_harvest
    @harvest = @plot.harvests.find(params[:id])
  end

  def harvest_params
    params.require(:harvest).permit(
      :harvested_on,
      :crop_year,
      :bags,
      :notes
    )
  end
end