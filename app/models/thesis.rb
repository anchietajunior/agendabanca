class Thesis < ApplicationRecord
  belongs_to :advisor, class_name: "User"

  enum :thesis_type, { tg1: "tg1", tg2: "tg2" }
  enum :status, {
    in_progress: "in_progress",
    ready_for_defense: "ready_for_defense",
    approved: "approved",
    rejected: "rejected"
  }

  has_many :thesis_students, dependent: :destroy
  has_many :students, through: :thesis_students

  private

  def maximum_two_students
    errors.add(:students, "can't have more than 2 students") if students.count > 2
  end
end
