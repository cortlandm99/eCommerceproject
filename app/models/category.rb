class Category < ApplicationRecord
  has_many :products

  validates :category, presence: true

  def self.ransackable_associations(auth_object = nil)
    [ "products" ]
  end

  def self.ransackable_attributes(auth_object = nil)
    [ "category", "created_at", "id", "updated_at" ]
  end
end
