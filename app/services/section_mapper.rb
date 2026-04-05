class SectionMapper
  # Oracle Park coordinate system from Statcast:
  # hc_x: horizontal position (pixels, ~0-250), 125 = dead center
  # hc_y: vertical position (pixels, ~0-250), lower = deeper
  #
  # Sections are approximate zones mapped from IdealSeat geometry.
  # Right field (RF) = positive x offset, Left field (LF) = negative x offset

  SECTIONS = [
    { section: 101, x_min: 195, x_max: 220, y_min: 160, y_max: 210 },  # 1B foul line
    { section: 102, x_min: 175, x_max: 195, y_min: 155, y_max: 205 },
    { section: 103, x_min: 160, x_max: 175, y_min: 150, y_max: 200 },
    { section: 104, x_min: 148, x_max: 160, y_min: 148, y_max: 195 },
    { section: 105, x_min: 138, x_max: 148, y_min: 145, y_max: 190 },
    { section: 136, x_min: 60,  x_max: 80,  y_min: 100, y_max: 145 },  # bleachers RF
    { section: 137, x_min: 80,  x_max: 95,  y_min: 95,  y_max: 140 },
    { section: 138, x_min: 95,  x_max: 110, y_min: 90,  y_max: 135 },
    { section: 139, x_min: 110, x_max: 120, y_min: 88,  y_max: 130 },
    { section: 140, x_min: 120, x_max: 130, y_min: 85,  y_max: 128 },
    { section: 142, x_min: 30,  x_max: 60,  y_min: 110, y_max: 160 },  # McCovey Cove
    { section: 114, x_min: 130, x_max: 145, y_min: 85,  y_max: 130 },  # CF
    { section: 108, x_min: 145, x_max: 160, y_min: 90,  y_max: 140 },
    { section: 109, x_min: 60,  x_max: 80,  y_min: 145, y_max: 175 },  # LF foul line
    { section: 110, x_min: 40,  x_max: 60,  y_min: 155, y_max: 195 }
  ]

  def self.map(hc_x, hc_y)
    return nil if hc_x.zero? && hc_y.zero?

    SECTIONS.find do |s|
      hc_x.between?(s[:x_min], s[:x_max]) &&
      hc_y.between?(s[:y_min], s[:y_max])
    end&.dig(:section)
  end
end
