class Payslip < ApplicationRecord
    belongs_to :employee
  
    validates :amount, presence: true, numericality: { greater_than: 0 }
    validates :pay_date, presence: true
  end