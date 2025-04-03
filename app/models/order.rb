class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_details
  has_many :products, through: :order_details

  validates :total_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :total_amount, numericality: true
end
