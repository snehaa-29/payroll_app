class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees do |t|
      t.string :name
      t.string :address
      t.string :email
      t.decimal :salary

      t.timestamps
    end
  end
end
