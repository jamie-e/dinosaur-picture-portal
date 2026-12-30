class Picture < ApplicationRecord
  belongs_to :species
  belongs_to :user
  has_many :user_likes, dependent: :destroy
  has_many :user_picture_comments, dependent: :destroy

  has_one_attached :image do |attachable|
    attachable.variant :small, resize_to_limit: [800, 800]
    attachable.variant :thumbnail, resize_to_limit: [200, 200]
  end

  validates :image, :title, presence: true

  def self.ransackable_associations(auth_object = nil)
    ["species", "user"]
  end

  def self.ransackable_attributes(auth_object = nil)
    ["show_on_public_site", "species_id", "title", "user_id"]
  end
end
