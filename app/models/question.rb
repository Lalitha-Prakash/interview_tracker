class Question < ApplicationRecord
  belongs_to :topic
  has_many :notes

  validates :title, presence: true

  validates :difficulty,
            inclusion: { in: %w[Easy Medium Hard] }

  validates :status,
            inclusion: { in: %w[Pending Solved Revisit] }
end