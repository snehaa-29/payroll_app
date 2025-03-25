class RenameSalaryToAmountInPayslips < ActiveRecord::Migration[8.0]
  def change
    rename_column :payslips, :salary, :amount
  end
end