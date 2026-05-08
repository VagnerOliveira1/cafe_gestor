module Plots
  class SummaryQuery
    def initialize(plot:)
      @plot = plot
    end

    def call
      {
        total_cost: total_cost,
        total_activities: total_activities,
        activities_this_month: activities_this_month,
        cost_per_hectare: cost_per_hectare
      }
    end

    private

    attr_reader :plot

    def activities
      plot.activities
    end

    def total_cost
      activities.with_costs.sum(:cost)
    end

    def total_activities
      activities.count
    end

    def activities_this_month
      activities.this_month.count
    end

    def cost_per_hectare
      return 0 if plot.area.to_f.zero?

      total_cost / plot.area
    end
  end
end