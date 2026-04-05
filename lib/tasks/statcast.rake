namespace :statcast do
  desc "Fetch and import Statcast batted ball data for Oracle Park"
  task import: :environment do
    season = ENV.fetch("SEASON", 2024).to_i
    StatcastService.new(season: season).fetch_and_store
    puts "Import complete. Total records: #{BattedBall.count}"
  end
end
