class CreateSongs < ActiveRecord::Migration[8.1]
  def change
    create_table :songs do |t|
      t.string :title, null: false
      t.string :youtube_music_url, null: false

      t.timestamps
    end
  end
end
