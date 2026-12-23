class Equipment < ApplicationRecord
  enum :category, { standard: 0, premium: 1 }
  has_many :inventories

  validates :name, :price_per_day, :deposit, presence: true
  validates :price_per_day, :deposit, numericality: true
  validates :add_on, numericality: { greater_than_or_equal_to: 0 }
end
