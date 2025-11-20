class ThesisStudent < ApplicationRecord
  belongs_to :thesis
  belongs_to :student

  validates :thesis_id, uniqueness: { scope: :student_id }
end
