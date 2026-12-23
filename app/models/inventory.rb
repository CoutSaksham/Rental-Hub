class Inventory < ApplicationRecord
  belongs_to :location, optional: true
  belongs_to :equipment
  has_many :unavailable_inventory_items, dependent: :destroy

  def current_status
    first_unavailable_entry = unavailable_inventory_items.min_by(&:start)
    first_unavailable_entry&.is_current? ? first_unavailable_entry.status : "Available"
  end
end
