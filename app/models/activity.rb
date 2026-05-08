class Activity < ApplicationRecord
  belongs_to :plot

  enum :activity_type, {
    fertilization: "fertilization",
    spraying: "spraying",
    irrigation: "irrigation",
    pruning: "pruning",
    harvest: "harvest",
    observation: "observation"
  }

  validates :activity_type, presence: true
  validates :occurred_at, presence: true

  scope :recent, -> {
    order(occurred_at: :desc)
  }

  scope :this_month, -> {
    where(
      occurred_at: Time.current.beginning_of_month..
                  Time.current.end_of_month
    )
  }

  scope :with_costs, -> {
    where.not(cost: nil)
  }

  scope :by_activity_type, ->(activity_type) {
    where(activity_type:)
  }
end