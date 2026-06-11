class Resume < ApplicationRecord
  belongs_to :user

  belongs_to :template, optional: true

  validates :full_name, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
end
