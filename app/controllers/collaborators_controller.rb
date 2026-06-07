class CollaboratorsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_collaborator, only: %i[show edit update destroy]

  def index
    @collaborators = current_user.collaborators.active.ordered
  end

  def show
    @records = @collaborator.harvest_daily_records
                            .includes(harvest: { plot: :farm })
                            .ordered
                            .limit(20)
  end

  def new
    @collaborator = current_user.collaborators.build
  end

  def create
    @collaborator = current_user.collaborators.build(collaborator_params)

    if @collaborator.save
      redirect_to collaborators_path, notice: "Colaborador cadastrado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @collaborator.update(collaborator_params)
      redirect_to collaborators_path, notice: "Colaborador atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @collaborator.update!(active: false)
    redirect_to collaborators_path, notice: "Colaborador desativado."
  end

  private

  def set_collaborator
    @collaborator = current_user.collaborators.find(params[:id])
  end

  def collaborator_params
    params.require(:collaborator).permit(:name, :cpf, :phone, :active)
  end
end
