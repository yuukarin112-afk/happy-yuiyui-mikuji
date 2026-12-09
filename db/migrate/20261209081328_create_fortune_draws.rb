class CreateFortuneDraws < ActiveRecord::Migration[8.1]
  def change
    create_table :fortune_draws do |t|
      t.references :user, null: false, foreign_key: true
      t.references :fortune, null: false, foreign_key: true
      t.references :song, null: false, foreign_key: true
      t.references :charm, null: false, foreign_key: true
      t.date :drawn_on, null: false

      t.timestamps
    end

    add_index :fortune_draws, %i[user_id drawn_on], unique: true
  end
end
