class CreateCharms < ActiveRecord::Migration[8.1]
  def change
    create_table :charms do |t|
      t.string :body, null: false

      t.timestamps
    end
  end
end
