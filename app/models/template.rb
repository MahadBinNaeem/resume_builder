class Template < ApplicationRecord
  has_many :resumes

  validates :name, presence: true

  scope :free,    -> { where(is_premium: false) }
  scope :premium, -> { where(is_premium: true) }
end
