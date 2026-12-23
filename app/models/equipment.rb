class Equipment < ApplicationRecord
  enum :category, { standard: 0, premium: 1 }
end
