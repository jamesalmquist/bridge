class Account < ApplicationRecord
  has_paper_trail

  validates :name, presence: true
  validates :subdomain, presence: true, uniqueness: true

  has_many :users, dependent: :destroy
end
