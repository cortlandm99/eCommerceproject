class StaticPage < ApplicationRecord
  validates :title, presence: true, uniqueness: true
  validates :content, presence: true

  def self.about_page
    find_by(title: "About")
  end

  def self.contact_page
    find_by(title: "Contact")
  end

  def self.ransackable_attributes(auth_object = nil)
    [ "content", "created_at", "id", "id_value", "title", "updated_at" ]
  end
end
