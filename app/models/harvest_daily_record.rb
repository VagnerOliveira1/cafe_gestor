class HarvestDailyRecord < ApplicationRecord
  belongs_to :harvest
  belongs_to :collaborator

  validates :worked_on, presence: true
  validates :baskets, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :liters,
            numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than: 60,
                            message: "deve ser entre 0 e 59" }
  validates :collaborator_id, uniqueness: { scope: [ :harvest_id, :worked_on ],
                                            message: "já tem registro nessa data para essa colheita" }

  scope :ordered, -> { order(worked_on: :desc, created_at: :desc) }
  scope :for_harvest, ->(harvest) { where(harvest: harvest) }
  scope :for_collaborator, ->(collaborator) { where(collaborator: collaborator) }
  scope :in_week, ->(date) { where(worked_on: date.beginning_of_week..date.end_of_week) }

  # Total em litros: cada balaio tem 60 litros
  LITERS_PER_BASKET = 60

  def total_liters
    (baskets * LITERS_PER_BASKET) + liters
  end

  def week_day_name
    I18n.l(worked_on, format: "%A")
  end
end
