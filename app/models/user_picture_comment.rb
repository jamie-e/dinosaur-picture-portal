class UserPictureComment < ApplicationRecord
  belongs_to :user
  belongs_to :picture

  has_rich_text :content

  validates :content, presence: true
end
