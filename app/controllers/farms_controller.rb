class FarmsController < ApplicationController
  before_action :set_farm, only: %i[
    show
    edit
    update
    destroy
  ]

  def index
    @farms = current_user.farms.order(:name)
  end

  def show
  end

  def new
    @farm = current_user.farms.build
  end

  def create
    @farm = current_user.farms.build(farm_params)

    if @farm.save
      redirect_to @farm, notice: "Fazenda criada com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @farm.update(farm_params)
      redirect_to @farm, notice: "Fazenda atualizada com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @farm.destroy

    redirect_to farms_path,
                notice: "Fazenda removida com sucesso."
  end

  private

  def set_farm
    @farm = current_user.farms.find(params[:id])
  end

  def farm_params
    params.require(:farm).permit(
      :name,
      :city,
      :state,
      :total_area
    )
  end
end