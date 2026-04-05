class BattedBall < ApplicationRecord
  scope :left_handed,  -> { where(batter_hand: "L") }
  scope :right_handed, -> { where(batter_hand: "R") }
  scope :home_runs,    -> { where(hit_type: "home_run") }
  scope :fouls,        -> { where(hit_type: "foul") }
end
