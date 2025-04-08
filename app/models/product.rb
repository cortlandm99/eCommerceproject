class Product < ApplicationRecord
  belongs_to :category
  has_many :order_details
  has_many :orders, through: :order_details

  has_one_attached :image

  validates :name, :description, :price, :stock_quantity, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :price, numericality: true
  validates :stock_quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "description", "id", "name", "price", "stock_quantity", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "category", "order_details", "orders" ]
  end

  def self.new_products
    where("created_at >= ?", 3.days.ago)
  end

  def self.recently_updated
    where("updated_at >= ?", 3.days.ago).where.not("created_at >= ?", 3.days.ago)
  end

  def self.on_sale
    where("price < ?", 100)
  end
end
