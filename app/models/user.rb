class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Bir kullanıcının birden fazla projesi olabilir
  has_many :projects, dependent: :destroy
end