class HeatmapController < ApplicationController
  def index
    @hand_filter = params[:hand]
    @section_counts = section_counts(@hand_filter)
    @max_count = @section_counts.values.max || 1
  end

  def section_detail
    section      = params[:section].to_i
    hand_filter  = params[:hand]

    scope = BattedBall.where(section: section)
    scope = scope.where(batter_hand: hand_filter) if hand_filter.present?

    total      = scope.count
    home_runs  = scope.home_runs.count
    in_play    = scope.where(hit_type: "in_play").count
    left_count = scope.left_handed.count
    right_count = scope.right_handed.count
    avg_ev     = scope.average(:exit_velocity).to_f.round(1)

    left_pct  = total > 0 ? ((left_count.to_f / total) * 100).round : 0
    right_pct = total > 0 ? ((right_count.to_f / total) * 100).round : 0

    stats = {
      total:             total,
      home_runs:         home_runs,
      in_play:           in_play,
      left_pct:          left_pct,
      right_pct:         right_pct,
      avg_exit_velocity: avg_ev,
      hand_filter:       hand_filter
    }

    insight = ClaudeInsightService.new.insight_for(section: section, stats: stats)

    render json: { section: section, stats: stats, insight: insight }
  end

  private

  def section_counts(hand_filter)
    scope = BattedBall.all
    scope = scope.where(batter_hand: hand_filter) if hand_filter.present?
    scope.group(:section).count
  end
end
