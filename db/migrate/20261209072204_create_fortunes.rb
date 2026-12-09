class CreateFortunes < ActiveRecord::Migration[8.1]
  def change
    create_table :fortunes do |t|
      t.string :name, null: false

      t.timestamps
    end
    add_index :fortunes, :name, unique: true
  end
end
