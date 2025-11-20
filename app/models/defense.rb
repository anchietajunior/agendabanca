class Defense < ApplicationRecord
  belongs_to :thesis
  has_many :committee_members, dependent: :destroy
  has_many :users, through: :committee_members

  enum :status, { scheduled: "scheduled", completed: "completed", cancelled: "cancelled" }

  validates :thesis_id, uniqueness: true
  validates :scheduled_at, :duration_minutes, :location, presence: true
  validates :duration_minutes, numericality: { greater_than: 0 }

  after_initialize :set_defaults

  private

  def set_defaults
    self.duration_minutes ||= 30
    self.status ||= :scheduled
  end
end
