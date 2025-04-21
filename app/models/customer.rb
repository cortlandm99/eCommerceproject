class Customer < ApplicationRecord
  has_many :orders

  devise :database_authenticatable, :registerable,
  :recoverable, :rememberable, :validatable

  def self.ransackable_associations(auth_object = nil)
    [ "orders" ]
  end

  def self.ransackable_attributes(auth_object = nil)
    [ "address", "created_at", "email", "id", "name",
    "password", "phone_number", "updated_at",
    "reset_password_token_cont", "reset_password_token_eq", "reset_password_token_start",
    "reset_password_token_end" ]
  end
end
