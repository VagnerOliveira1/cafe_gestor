class ActivitiesController < ApplicationController
  before_action :set_farm
  before_action :set_plot
  before_action :set_activity, only: %i[
    show
    edit
    update
    destroy
  ]

  def index
    @activities = @plot.activities.recent

    if params[:activity_type].present?
    @activities = @activities.by_activity_type(
        params[:activity_type]
    )
    end
  end

  def show
  end

  def new
    @activity = @plot.activities.build(
      occurred_at: Time.current
    )
  end

  def create
    @activity = Activities::Creator.new(
        plot: @plot,
        params: activity_params
    ).call

    if @activity.persisted?
      redirect_to [@farm, @plot, @activity],
                  notice: "Atividade registrada com sucesso."
    else
      render :new,
             status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @activity.update(activity_params)
      redirect_to [@farm, @plot, @activity],
                  notice: "Atividade atualizada com sucesso."
    else
      render :edit,
             status: :unprocessable_entity
    end
  end

  def destroy
    @activity.destroy

    redirect_to farm_plot_activities_path(@farm, @plot),
                notice: "Atividade removida com sucesso."
  end

  private

  def set_farm
    @farm = current_user.farms.find(params[:farm_id])
  end

  def set_plot
    @plot = @farm.plots.find(params[:plot_id])
  end

  def set_activity
    @activity = @plot.activities.find(params[:id])
  end

  def activity_params
    params.require(:activity).permit(
      :activity_type,
      :occurred_at,
      :description,
      :cost,
      :quantity,
      :unit
    )
  end
end