class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :pictures, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }
  validates :first_name, :last_name, presence: true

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
