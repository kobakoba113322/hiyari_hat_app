class User < ApplicationRecord
  has_secure_password
  has_many :incidents
  validates :name, presence: { message: "氏名は必須です" }
end
