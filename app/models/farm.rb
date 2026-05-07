class Farm < ApplicationRecord
  belongs_to :user
  has_many :plots, dependent: :destroy

  validates :name, presence: true
  validates :city, presence: true
  validates :state, presence: true
end
