class Plot < ApplicationRecord
  belongs_to :farm

  validates :name, presence: true
  validates :coffee_type, presence: true
  validates :area, presence: true
end
