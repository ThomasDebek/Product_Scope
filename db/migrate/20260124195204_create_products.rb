class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.string :description
      t.boolean :completed, default: false

      t.timestamps
    end
  end
end
