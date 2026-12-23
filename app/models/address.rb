class Address < ApplicationRecord
  belongs_to :addressable, polymorphic: true

  validates :address_line_1, :city, :state, :country, :postal_code, presence: true
  validates :address_line_1, uniqueness: { scope: [:address_line_2, :city, :state, :country, :addressable_type] }
end
