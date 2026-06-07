class Collaborator < ApplicationRecord
  belongs_to :user
  has_many :harvest_daily_records, dependent: :destroy

  validates :name, presence: true, length: { maximum: 100 }, uniqueness: { scope: :user_id, message: "já está cadastrado" }
  validates :cpf, format: { with: /\A\d{3}\.\d{3}\.\d{3}-\d{2}\z/, message: "deve estar no formato 000.000.000-00" },
                  allow_blank: true
  validates :liters, numericality: false # só no record

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:name) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[name cpf active]
  end
end
