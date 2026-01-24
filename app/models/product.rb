
class Product < ApplicationRecord
  validates :name, presence: true

  scope :completed, -> { where(completed: true) }
  scope :active,    -> { where(completed: false) }
end