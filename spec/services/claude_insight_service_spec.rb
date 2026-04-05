require 'rails_helper'

RSpec.describe ClaudeInsightService do
    let(:stats) do
    {
        total: 100, home_runs: 10, in_play: 90,
        left_pct: 40, right_pct: 60,
        avg_exit_velocity: 88.5, hand_filter: nil
    }
    end

    let(:fake_message)  { double(text: "This section sees a lot of action.") }
    let(:fake_response) { double(content: [ fake_message ]) }
    let(:fake_messages) { double(create: fake_response) }
    let(:fake_client)   { double(messages: fake_messages) }

    before do
        allow(Anthropic::Client).to receive(:new).and_return(fake_client)
    end

    describe "#insight_for" do
        context "when Claude API returns a response" do
            it "returns insight text" do
                result = ClaudeInsightService.new.insight_for(section: 104, stats: stats)
                expect(result).to eq("This section sees a lot of action.")
            end

            it "caches the response" do
                ClaudeInsightService.new.insight_for(section: 104, stats: stats)
                cached = Rails.cache.read("claude_insight_section_104_hand_all")
                expect(cached).to eq("This section sees a lot of action.")
            end
        end

        context "when Claude API raises an error" do
            let(:fake_messages) { double }
            before do
                allow(fake_client).to receive(:messages).and_raise(StandardError, "API unavailable")
            end

            it "returns a fallback message" do
                result = ClaudeInsightService.new.insight_for(section: 104, stats: stats)
                expect(result).to include("No insight available")
            end
        end
    end
end
