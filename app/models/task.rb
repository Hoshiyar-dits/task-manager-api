class Task < ApplicationRecord
  belongs_to :user

  attribute :status, :integer
  enum :status, { pending: 0, completed: 1 }, default: :pending

  validates :title, presence: true
end
