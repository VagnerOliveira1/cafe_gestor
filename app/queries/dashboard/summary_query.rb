module Dashboard
  class SummaryQuery
    def initialize(user:)
      @user = user
    end

    def call
      {
        farms_count: farms.count,
        plots_count: plots.count,
        total_hectares: plots.sum(:area),
        activities_count: activities.count,
        total_cost: activities.sum(:cost)
      }
    end

    private

    attr_reader :user

    def farms
      user.farms
    end

    def plots
      Plot.joins(:farm)
          .where(farm: farms)
    end

    def activities
      Activity.joins(plot: :farm)
              .where(farms: {
                id: farms.select(:id)
              })
    end
  end
end