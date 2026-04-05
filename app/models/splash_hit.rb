class SplashHit < ApplicationRecord
  scope :by_season,      ->(year) { where(season: year) }
  scope :chronological,  -> { order(game_date: :asc) }
end
