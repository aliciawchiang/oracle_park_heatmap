class CreateBattedBalls < ActiveRecord::Migration[8.0]
  def change
    create_table :batted_balls do |t|
      t.integer  :section
      t.float    :spray_angle
      t.float    :exit_velocity
      t.float    :launch_angle
      t.string   :hit_type
      t.string   :batter_hand
      t.string   :batter_name
      t.date     :game_date
      t.integer  :season
      t.timestamps
    end

    add_index :batted_balls, :section
    add_index :batted_balls, :batter_hand
    add_index :batted_balls, :hit_type
  end
end
