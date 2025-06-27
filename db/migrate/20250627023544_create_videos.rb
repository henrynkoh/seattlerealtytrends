class CreateVideos < ActiveRecord::Migration[7.1]
  def change
    create_table :videos do |t|
      t.references :listing, null: false, foreign_key: true
      t.text :script
      t.string :video_path
      t.string :thumbnail_path
      t.string :youtube_id
      t.string :status

      t.timestamps
    end
  end
end
