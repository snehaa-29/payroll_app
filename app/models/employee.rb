class Employee < ApplicationRecord
  has_many :payslips, dependent: :destroy

  validates :name, :address, :email, :salary, presence: true
  validates :email, uniqueness: true
  validates :salary, numericality: { greater_than: 0 }

  before_create :create_user_account
  before_save :downcase_email

  private

  def downcase_email
    self.email = email.downcase
  end

  def create_user_account
    User.create!(
      name: self.name,
      email: self.email,
      password: 'default_password',  
      role: 'employee'
    )
  end

end