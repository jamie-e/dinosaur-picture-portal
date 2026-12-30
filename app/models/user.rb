class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :confirmable

  enum :role, { admin: 0, user: 1 }

  has_many :pictures, dependent: :destroy
  has_many :user_likes, dependent: :destroy
  has_many :liked_pictures, through: :user_likes, source: :picture
  has_many :user_picture_comments, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :first_name, :last_name, presence: true

  validates(
    :password,
    format: {
      with: /\A(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9\s]).+\z/,
      message: "must include an uppercase letter, a number, and a special character"
    },
    allow_blank: true
  )

  def active_for_authentication?
    # Don't let inactive users log in
    super && active?
  end

  def full_name
    "#{first_name} #{last_name}"
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end

  def self.ransackable_attributes(auth_object = nil)
    ["email", "first_name", "last_name"]
  end
end
