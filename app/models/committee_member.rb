class CommitteeMember < ApplicationRecord
  belongs_to :defense
  belongs_to :user

  enum :role, { advisor: "advisor", examiner: "examiner" }

  validates :defense_id, uniqueness: { scope: :user_id }
  validates :role, presence: true
end
