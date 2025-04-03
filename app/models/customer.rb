class Customer < ApplicationRecord
  has_many :orders

  validates :name, :email, :password, :address, :phone_number, presence: true
end
