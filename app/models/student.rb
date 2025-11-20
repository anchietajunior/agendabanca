class Student < ApplicationRecord
  has_many :thesis_students, dependent: :destroy
  has_many :theses, through: :thesis_students
end
