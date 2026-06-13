class User < ApplicationRecord
  #actives different password features
  has_secure_password

  #for wishlist
  has_many :favorites
  has_many :favorite_products, through: :favorites, source: :product

  #makes sure user is always entered and no two accounts are used
  validates :userid, presence: true, uniqueness: true
end
