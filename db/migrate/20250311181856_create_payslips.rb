class CreatePayslips < ActiveRecord::Migration[8.0]
  def change
    create_table :payslips do |t|
      t.integer :employee_id
      t.string :month
      t.integer :year
      t.decimal :salary

      t.timestamps
    end
  end
end
