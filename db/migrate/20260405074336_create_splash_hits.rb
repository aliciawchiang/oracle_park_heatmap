class CreateSplashHits < ActiveRecord::Migration[8.0]
  def change
    create_table :splash_hits do |t|
      t.string  :batter_name
      t.date    :game_date
      t.integer :season
      t.float   :distance
      t.float   :exit_velocity
      t.string  :pitcher_name
      t.string  :video_url
      t.timestamps
    end

    add_index :splash_hits, :season
  end
end
