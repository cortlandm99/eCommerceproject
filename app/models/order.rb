class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_details
  has_many :products, through: :order_details

  validates :total_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :total_amount, numericality: true

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "id", "order_date", "total_amount", "updated_at", "stripe_payment_id" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "customer", "order_details", "products" ]
  end
end
