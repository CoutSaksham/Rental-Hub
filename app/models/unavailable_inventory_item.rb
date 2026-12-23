class UnavailableInventoryItem < ApplicationRecord
  belongs_to :inventory

  validates :start, presence: true
  validates :end, comparison: { greater_than: :start }, allow_nil: true
  validate :ensure_no_overlap_in_time

  def is_current?
    start <= Time.current && (self.end.nil? || self.end >= Time.current)
  end

  private def ensure_no_overlap_in_time
    overlapping_entries = UnavailableInventoryItem
      .where(inventory_id: inventory_id)
      .where.not(id: id)
      .where(
        '(:end IS NULL OR start <= :end)
        AND ("end" IS NULL OR "end" >= :start)',
        start: start,
        end: self.end
      )

    if overlapping_entries.exists?
      errors.add(:base, "cannot have overlapping durations")
    end
  end

end
