class Harvest < ApplicationRecord
  belongs_to :plot

  validates :harvested_on, presence: true
  validates :crop_year, presence: true
  validates :bags, presence: true

  before_save :calculate_productivity

  scope :recent, -> {
    order(harvested_on: :desc)
  }

  private

  def calculate_productivity
    return if plot.area.to_f.zero?

    self.productivity_per_hectare =
      bags / plot.area
  end
end
