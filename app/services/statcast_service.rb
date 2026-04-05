require "csv"

class StatcastService
  ORACLE_PARK_VENUE_ID = 2395
  LOCAL_DATA_PATH = Rails.root.join("db/data/statcast_2024.csv")

  def initialize(season: 2024)
    @season = season
  end

  def fetch_and_store
    Rails.logger.info "Importing Statcast data for season #{@season}..."
    raw = read_data
    rows = parse_csv(raw)
    store(rows)
    Rails.logger.info "Done — #{rows.size} records imported."
  end

  private

  def read_data
    raise "CSV file not found at #{LOCAL_DATA_PATH}" unless File.exist?(LOCAL_DATA_PATH)
    File.read(LOCAL_DATA_PATH)
  end

  def parse_csv(raw)
    rows = []
    CSV.parse(raw, headers: true, liberal_parsing: true) do |row|
      next if row["launch_angle"].blank? || row["hc_x"].blank? || row["hc_y"].blank?

      hit_x   = row["hc_x"].to_f
      hit_y   = row["hc_y"].to_f
      section = SectionMapper.map(hit_x, hit_y)
      next if section.nil?

      rows << {
        batter_name:   row["player_name"],
        batter_hand:   row["stand"],
        hit_type:      normalize_hit_type(row["events"]),
        exit_velocity: row["launch_speed"].to_f,
        launch_angle:  row["launch_angle"].to_f,
        spray_angle:   hit_x,
        section:       section,
        game_date:     parse_date(row["game_date"]),
        season:        @season
      }
    rescue ArgumentError
      next
    end
    rows
  end

  def store(rows)
    return Rails.logger.info("No rows to import.") if rows.empty?
    rows.each_slice(500) { |batch| BattedBall.insert_all(batch) }
  end

  def normalize_hit_type(event)
    case event
    when "home_run" then "home_run"
    when "sac_fly"  then "foul"
    else "in_play"
    end
  end

  def parse_date(str)
    Date.parse(str) rescue nil
  end
end
