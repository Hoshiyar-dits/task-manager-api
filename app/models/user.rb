class User < ApplicationRecord
  has_secure_password

  has_many :tasks, dependent: :destroy

  attribute :status, :integer
  enum :status, { inactive: 0, active: 1 }, default: :active

  validates :email, presence: true, uniqueness: true
end
