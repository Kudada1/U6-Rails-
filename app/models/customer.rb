class Customer < ApplicationRecord
	has_one_attached :image

	validates :full_name, presence: true
	validates :email_address,
						format: { with: URI::MailTo::EMAIL_REGEXP },
						allow_blank: true

	scope :alphabetized, -> { order(:full_name) }
	scope :missing_email, -> { where(email_address: [nil, ""]) }
end
