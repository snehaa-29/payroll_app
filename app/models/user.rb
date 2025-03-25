class User < ApplicationRecord
  has_secure_password

  enum :role, { employee: 0, admin: 1}

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }

  def admin?
    role == 'admin'
  end

  
end
