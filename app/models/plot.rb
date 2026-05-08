class Plot < ApplicationRecord
  belongs_to :farm
  has_many :activities, dependent: :destroy
  has_many :harvests, dependent: :destroy

  enum :coffee_type, {
    conilon: "conilon",
    arabica: "arabica"
  }

  validates :name, presence: true
  validates :coffee_type, presence: true
  validates :area, presence: true
end
