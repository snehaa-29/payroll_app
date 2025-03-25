class AddPayDateToPayslips < ActiveRecord::Migration[8.0]
  def change
    add_column :payslips, :pay_date, :date
  end
end
