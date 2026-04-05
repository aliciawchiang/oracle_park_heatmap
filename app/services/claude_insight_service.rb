class ClaudeInsightService
    def initialize
        @client = Anthropic::Client.new(
            api_key: Rails.application.credentials.dig(:anthropic, :api_key)
        )
    end

    def insight_for(section:, stats:)
        cached = Rails.cache.read(cache_key(section, stats[:hand_filter]))
    return cached if cached

    response = @client.messages.create(
        model:      "claude-sonnet-4-5-20250929",
        max_tokens: 200,
        system:     system_prompt,
        messages:   [{ role: "user", content: user_prompt(section, stats) }]
    )

    text = response.content.first.text
    Rails.cache.write(cache_key(section, stats[:hand_filter]), text, expires_in: 24.hours)
    text
    rescue => e
        Rails.logger.error "Claude API error: #{e.class} — #{e.message}"
        "No insight available for this section right now."
    end


    private

    def system_prompt
        "You are a baseball data analyst helping fans decide where to sit at Oracle Park in San Francisco. " \
        "Given Statcast batted ball data for a seating section, write 2-3 sentences explaining: " \
        "how often balls reach this zone, what types of balls land here, and any handedness patterns worth knowing. " \
        "Be specific, practical, and conversational. Interpret the data — do not just restate the numbers."
    end

    def user_prompt(section, stats)
        hand_note = case stats[:hand_filter]
                    when "L" then "Filtered to left-handed batters only."
                    when "R" then "Filtered to right-handed batters only."
                    else "All batters included."
                    end

        "Section #{section} at Oracle Park. #{hand_note}\n\n" \
        "Total balls in play reaching this section: #{stats[:total]}\n" \
        "Home runs: #{stats[:home_runs]}\n" \
        "Other balls in play: #{stats[:in_play]}\n" \
        "Left-handed batter share: #{stats[:left_pct]}%\n" \
        "Right-handed batter share: #{stats[:right_pct]}%\n" \
        "Average exit velocity: #{stats[:avg_exit_velocity]} mph\n"
    end

    def cache_key(section, hand_filter)
        "claude_insight_section_#{section}_hand_#{hand_filter || 'all'}"
    end
end