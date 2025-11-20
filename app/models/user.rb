class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :committee_members, dependent: :destroy
  has_many :defenses, through: :committee_members
  has_many :availabilities, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
