module Activities
  class Creator
    def initialize(plot:, params:)
      @plot = plot
      @params = params
    end

    def call
      activity = @plot.activities.build(@params)

      ActiveRecord::Base.transaction do
        activity.save!

        # futuras regras:
        # update stock
        # create audit
        # notify
        # recalculate indicators
      end

      activity
    rescue ActiveRecord::RecordInvalid
      activity
    end
  end
end