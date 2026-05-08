class PlotsController < ApplicationController
  before_action :set_farm
  before_action :set_plot, only: %i[
    show
    edit
    update
    destroy
  ]

  def index
    @plots = @farm.plots.order(:name)
  end

  def show
    @summary = Plots::SummaryQuery.new(
      plot: @plot
    ).call
  end

  def new
    @plot = @farm.plots.build
  end

  def create
    @plot = @farm.plots.build(plot_params)

    if @plot.save
      redirect_to [@farm, @plot],
                  notice: "Talhão criado com sucesso."
    else
      render :new,
             status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @plot.update(plot_params)
      redirect_to [@farm, @plot],
                  notice: "Talhão atualizado com sucesso."
    else
      render :edit,
             status: :unprocessable_entity
    end
  end

  def destroy
    @plot.destroy

    redirect_to farm_plots_path(@farm),
                notice: "Talhão removido com sucesso."
  end

  private

  def set_farm
    @farm = current_user.farms.find(params[:farm_id])
  end

  def set_plot
    @plot = @farm.plots.find(params[:id])
  end

  def plot_params
    params.require(:plot).permit(
      :name,
      :coffee_type,
      :variety,
      :area,
      :spacing_between_rows,
      :spacing_between_plants,
      :plant_quantity
    )
  end
end