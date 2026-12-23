class Location < ApplicationRecord
  has_one :address, as: :addressable, dependent: :destroy
  accepts_nested_attributes_for :address
  has_many :inventories

  validates :opening_time, :closing_time, presence: true
  validate :closing_time_not_earlier_that_opening_time
  validates :address, presence: true

  before_destroy :ensure_a_location_remains
  after_destroy :reset_default_location,
                 if: ->(location) { location.id == Setting.get("default_location").to_i }

  def set_as_default
    Setting.set("default_location", self.id)
  end

  def is_default?
    id == Setting.get("default_location").to_i
  end

  private def closing_time_not_earlier_that_opening_time
    return if closing_time > opening_time

    errors.add(:closing_time, "has to be later than opening time")
  end

  private def ensure_a_location_remains
    return unless Location.count == 1

    errors.add(:base, "Cannot delete the last location")
    throw :abort
  end

  private def reset_default_location
    Setting.set("default_location", Location.first.id)
  end
end
