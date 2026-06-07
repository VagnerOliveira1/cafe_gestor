class Harvest < ApplicationRecord
  has_many :harvest_daily_records, dependent: :destroy
  has_many :collaborators, through: :harvest_daily_records
  belongs_to :plot

  validates :harvested_on, presence: true
  validates :crop_year, presence: true

  validates :raw_bags,
            numericality: {
              greater_than_or_equal_to: 0
            },
            allow_nil: true

  validates :processed_bags,
            numericality: {
              greater_than_or_equal_to: 0
            },
            allow_nil: true

  validates :harvest_price_per_bag,
            numericality: {
              greater_than_or_equal_to: 0
            },
            allow_nil: true

  before_save :calculate_yield_ratio
  before_save :calculate_harvest_total_cost
  before_save :calculate_productivity

  scope :recent, -> {
    order(harvested_on: :desc)
  }
  def total_daily_baskets
    harvest_daily_records.sum(:baskets)
  end
  
  def total_daily_liters
    harvest_daily_records.sum(:liters)
  end

  def total_daily_volume_liters
    (total_daily_baskets * HarvestDailyRecord::LITERS_PER_BASKET) + total_daily_liters
  end
  
  def records_by_collaborator
    harvest_daily_records
      .includes(:collaborator)
      .group_by(&:collaborator)
      .transform_values do |records|
        {
          records: records,
          total_baskets: records.sum(&:baskets),
          total_liters: records.sum(&:liters),
          total_volume: records.sum(&:total_liters)
        }
      end
  end
  private

  def calculate_yield_ratio
    return if raw_bags.to_f.zero?
    return if processed_bags.to_f.zero?

    self.yield_ratio =
      raw_bags / processed_bags
  end

  def calculate_harvest_total_cost
    return if raw_bags.blank?
    return if harvest_price_per_bag.blank?

    self.harvest_total_cost =
      raw_bags * harvest_price_per_bag
  end

  def calculate_productivity
    return if plot.area.to_f.zero?
    return if processed_bags.to_f.zero?

    self.productivity_per_hectare =
      processed_bags / plot.area
  end
  
end
